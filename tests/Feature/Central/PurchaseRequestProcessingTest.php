<?php

namespace Tests\Feature\Central;

use App\Enums\PurchaseRequestItemStatus;
use App\Enums\PurchaseRequestItemType;
use App\Enums\PurchaseRequestStatus;
use App\Enums\UserRole;
use App\Models\ActivityLog;
use App\Models\Item;
use App\Models\ItemCategory;
use App\Models\PurchaseOrder;
use App\Models\PurchaseRequest;
use App\Models\PurchaseRequestItem;
use App\Models\Store;
use App\Models\StoreStock;
use App\Models\Unit;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Inertia\Testing\AssertableInertia as Assert;
use Tests\TestCase;

class PurchaseRequestProcessingTest extends TestCase
{
    use RefreshDatabase;

    public function test_central_queue_excludes_drafts_and_supports_filters(): void
    {
        $admin = User::factory()->centralAdmin()->create();
        [$matchingRequest] = $this->submittedRequest(storeCode: 'PP', specialName: 'Standing Flower');
        PurchaseRequest::factory()->create(['number' => 'REQ/DRAFT/2026/10/0001']);
        $this->submittedRequest(storeCode: 'OTHER', specialName: 'Display');

        $this->actingAs($admin)->get(route('central.requests.index', [
            'store_id' => $matchingRequest->store_id,
            'status' => PurchaseRequestStatus::SUBMITTED->value,
            'type' => PurchaseRequestItemType::SPECIAL->value,
            'keyword' => 'Standing Flower',
            'date_from' => now()->subDay()->toDateString(),
            'date_to' => now()->addDay()->toDateString(),
        ]))->assertOk()->assertInertia(fn (Assert $page) => $page
            ->component('central/requests/index')
            ->has('requests.data', 1)
            ->where('requests.data.0.id', $matchingRequest->id)
            ->where('statuses', [
                ['value' => 'SUBMITTED', 'label' => 'Diajukan'],
                ['value' => 'PROCESSED', 'label' => 'Disetujui'],
                ['value' => 'REJECTED', 'label' => 'Ditolak'],
                ['value' => 'CANCELLED', 'label' => 'Dibatalkan'],
            ])
            ->where('filters.date_from', now()->subDay()->toDateString())
            ->where('filters.date_to', now()->addDay()->toDateString()));
    }

    public function test_request_detail_hides_legacy_order_lifecycle_history(): void
    {
        $admin = User::factory()->centralAdmin()->create();
        [$request] = $this->submittedRequest();
        $request->update(['status' => PurchaseRequestStatus::PROCESSED, 'processed_at' => now()]);
        $request->statusHistories()->create([
            'from_status' => PurchaseRequestStatus::SUBMITTED->value,
            'to_status' => PurchaseRequestStatus::PROCESSED->value,
            'changed_by' => $admin->id,
        ]);
        $request->statusHistories()->create([
            'from_status' => 'PROCESSED',
            'to_status' => 'ORDERED',
            'changed_by' => $admin->id,
        ]);
        $request->statusHistories()->create([
            'from_status' => 'ORDERED',
            'to_status' => 'COMPLETED',
            'changed_by' => $admin->id,
        ]);

        $this->actingAs($admin)->get(route('central.requests.show', $request))
            ->assertOk()
            ->assertInertia(fn (Assert $page) => $page
                ->component('central/requests/show')
                ->where('purchaseRequest.status', PurchaseRequestStatus::PROCESSED->value)
                ->has('purchaseRequest.status_histories', 1)
                ->where('purchaseRequest.status_histories.0.to_status', PurchaseRequestStatus::PROCESSED->value));
    }

    public function test_central_admin_can_process_mixed_request_with_reduced_and_rejected_lines(): void
    {
        $admin = User::factory()->centralAdmin()->create();
        [$request, $stockLine, $specialLine] = $this->submittedRequest();

        $this->actingAs($admin)->post(route('central.requests.process', $request), [
            'items' => [
                $stockLine->id => ['id' => $stockLine->id, 'approved_quantity' => 3],
                $specialLine->id => ['id' => $specialLine->id, 'approved_quantity' => 0],
            ],
            'notes' => 'Stok disetujui sebagian.',
        ])->assertRedirect(route('central.requests.show', $request));

        $request->refresh();
        $this->assertSame(PurchaseRequestStatus::PROCESSED, $request->status);
        $this->assertNotNull($request->processed_at);
        $this->assertDatabaseHas('purchase_request_items', [
            'id' => $stockLine->id, 'approved_quantity' => 3, 'status' => PurchaseRequestItemStatus::APPROVED->value,
        ]);
        $this->assertDatabaseHas('purchase_request_items', [
            'id' => $specialLine->id, 'approved_quantity' => 0, 'status' => PurchaseRequestItemStatus::REJECTED->value,
        ]);
        $this->assertDatabaseHas('purchase_request_status_histories', [
            'purchase_request_id' => $request->id,
            'from_status' => PurchaseRequestStatus::SUBMITTED->value,
            'to_status' => PurchaseRequestStatus::PROCESSED->value,
            'changed_by' => $admin->id,
            'notes' => 'Stok disetujui sebagian.',
        ]);
        $this->assertDatabaseHas('activity_logs', ['action' => 'purchase_request.processed', 'entity_id' => $request->id]);
        $this->assertDatabaseHas('purchase_orders', [
            'purchase_request_id' => $request->id,
            'status' => 'DRAFT',
        ]);
        $this->assertSame(10, $stockLine->fresh()->requested_quantity);
        $this->assertSame(3, $stockLine->fresh()->approved_quantity);
        $order = PurchaseOrder::query()->where('purchase_request_id', $request->id)->firstOrFail();
        $this->assertDatabaseHas('purchase_order_items', [
            'purchase_order_id' => $order->id,
            'quantity' => 3,
        ]);
        $this->assertDatabaseHas('purchase_order_request_items', [
            'purchase_request_item_id' => $stockLine->id,
            'allocated_quantity' => 3,
        ]);
        $this->assertDatabaseMissing('purchase_order_request_items', [
            'purchase_request_item_id' => $specialLine->id,
        ]);
        $audit = ActivityLog::query()->where('action', 'purchase_request.processed')->where('entity_id', $request->id)->firstOrFail();
        $this->assertSame(3, $audit->new_values['approved_quantities'][(string) $stockLine->id]);
    }

    public function test_approval_cannot_exceed_requested_quantity_or_omit_lines(): void
    {
        $admin = User::factory()->centralAdmin()->create();
        [$request, $stockLine, $specialLine] = $this->submittedRequest();

        $this->actingAs($admin)->post(route('central.requests.process', $request), [
            'items' => [
                $stockLine->id => ['id' => $stockLine->id, 'approved_quantity' => 11],
                $specialLine->id => ['id' => $specialLine->id, 'approved_quantity' => 1],
            ],
        ])->assertSessionHasErrors("items.{$stockLine->id}.approved_quantity");

        $this->assertSame(PurchaseRequestStatus::SUBMITTED, $request->fresh()->status);
        $this->assertNull($stockLine->fresh()->approved_quantity);

        $this->actingAs($admin)->post(route('central.requests.process', $request), [
            'items' => [$stockLine->id => ['id' => $stockLine->id, 'approved_quantity' => 1]],
        ])->assertSessionHasErrors('items');
        $this->assertSame(PurchaseRequestStatus::SUBMITTED, $request->fresh()->status);
    }

    public function test_all_zero_approvals_must_use_reject_action(): void
    {
        $admin = User::factory()->centralAdmin()->create();
        [$request, $stockLine, $specialLine] = $this->submittedRequest();

        $this->actingAs($admin)->post(route('central.requests.process', $request), [
            'items' => [
                $stockLine->id => ['id' => $stockLine->id, 'approved_quantity' => 0],
                $specialLine->id => ['id' => $specialLine->id, 'approved_quantity' => 0],
            ],
        ])->assertSessionHasErrors('items');

        $this->assertSame(PurchaseRequestStatus::SUBMITTED, $request->fresh()->status);
    }

    public function test_approved_quantity_must_be_a_whole_number(): void
    {
        $admin = User::factory()->centralAdmin()->create();
        [$request, $stockLine, $specialLine] = $this->submittedRequest();

        $this->actingAs($admin)->post(route('central.requests.process', $request), [
            'items' => [
                $stockLine->id => ['id' => $stockLine->id, 'approved_quantity' => '2.99'],
                $specialLine->id => ['id' => $specialLine->id, 'approved_quantity' => 1],
            ],
        ])->assertSessionHasErrors("items.{$stockLine->id}.approved_quantity");

        $this->assertSame(PurchaseRequestStatus::SUBMITTED, $request->fresh()->status);
        $this->assertNull($stockLine->fresh()->approved_quantity);
    }

    public function test_central_admin_can_reject_entire_request_with_reason(): void
    {
        $admin = User::factory()->centralAdmin()->create();
        [$request] = $this->submittedRequest();

        $this->actingAs($admin)->post(route('central.requests.reject', $request), [
            'reason' => 'Kebutuhan tidak disetujui.',
        ])->assertRedirect(route('central.requests.show', $request));

        $this->assertSame(PurchaseRequestStatus::REJECTED, $request->fresh()->status);
        $this->assertSame(0, $request->items()->where('status', '!=', PurchaseRequestItemStatus::REJECTED->value)->count());
        $this->assertDatabaseHas('purchase_request_status_histories', [
            'purchase_request_id' => $request->id,
            'to_status' => PurchaseRequestStatus::REJECTED->value,
            'notes' => 'Kebutuhan tidak disetujui.',
        ]);
        $this->assertDatabaseHas('activity_logs', ['action' => 'purchase_request.rejected', 'entity_id' => $request->id]);
    }

    public function test_reject_requires_reason_and_processed_request_cannot_be_processed_again(): void
    {
        $admin = User::factory()->centralAdmin()->create();
        [$request, $stockLine, $specialLine] = $this->submittedRequest();

        $this->actingAs($admin)->post(route('central.requests.reject', $request), [])
            ->assertSessionHasErrors('reason');

        $payload = ['items' => [
            $stockLine->id => ['id' => $stockLine->id, 'approved_quantity' => 1],
            $specialLine->id => ['id' => $specialLine->id, 'approved_quantity' => 1],
        ]];
        $this->actingAs($admin)->post(route('central.requests.process', $request), $payload)->assertSessionHasNoErrors();
        $this->actingAs($admin)->post(route('central.requests.process', $request), $payload)->assertForbidden();
        $this->actingAs($admin)->post(route('central.requests.reject', $request), ['reason' => 'Terlambat'])->assertForbidden();
    }

    public function test_purchasing_and_management_are_read_only_and_store_pic_is_blocked(): void
    {
        [$request, $stockLine, $specialLine] = $this->submittedRequest();
        $payload = ['items' => [
            $stockLine->id => ['id' => $stockLine->id, 'approved_quantity' => 1],
            $specialLine->id => ['id' => $specialLine->id, 'approved_quantity' => 1],
        ]];

        foreach ([UserRole::PURCHASING, UserRole::MANAGEMENT] as $role) {
            $user = User::factory()->create(['role' => $role]);
            $this->actingAs($user)->get(route('central.requests.show', $request))->assertOk();
            $this->actingAs($user)->post(route('central.requests.process', $request), $payload)->assertForbidden();
            $this->actingAs($user)->post(route('central.requests.reject', $request), ['reason' => 'Blocked'])->assertForbidden();
        }

        $pic = User::factory()->create();
        $this->actingAs($pic)->get(route('central.requests.index'))->assertForbidden();
    }

    public function test_short_stock_blocks_even_reduced_approval_and_detail_reports_live_availability(): void
    {
        $admin = User::factory()->superAdmin()->create();
        [$request, $stockLine, $specialLine] = $this->submittedRequest();
        StoreStock::query()->update(['quantity' => 9]);
        $this->actingAs($admin)->get(route('central.requests.show', $request))
            ->assertInertia(fn (Assert $page) => $page
                ->where('stockChecks.0.requested', 10)
                ->where('stockChecks.0.available', 9)
                ->has('relatedOrders', 0));
        $this->actingAs($admin)->post(route('central.requests.process', $request), ['items' => [
            ['id' => $stockLine->id, 'approved_quantity' => 1],
            ['id' => $specialLine->id, 'approved_quantity' => 1],
        ]])->assertSessionHasErrors('stock');
        $this->assertSame(PurchaseRequestStatus::SUBMITTED, $request->fresh()->status);
        $this->assertNull($stockLine->fresh()->approved_quantity);
        $this->assertDatabaseCount('purchase_orders', 0);
        $this->assertDatabaseMissing('activity_logs', ['action' => 'purchase_request.processed']);
    }

    public function test_detail_includes_direct_and_allocated_orders_without_duplicates_or_unrelated_orders(): void
    {
        $admin = User::factory()->centralAdmin()->create();
        [$request, $stockLine] = $this->submittedRequest();
        $direct = PurchaseOrder::factory()->create(['purchase_request_id' => $request->id]);
        $allocated = PurchaseOrder::factory()->create(['purchase_request_id' => null]);
        foreach ([$direct, $allocated] as $order) {
            $line = $order->items()->create([
                'item_type' => 'STOCK', 'item_id' => $stockLine->item_id,
                'unit_id' => $stockLine->unit_id, 'quantity' => 1,
            ]);
            $line->allocations()->create(['purchase_request_item_id' => $stockLine->id, 'allocated_quantity' => 1]);
        }
        PurchaseOrder::factory()->create();
        $this->actingAs($admin)->get(route('central.requests.show', $request))
            ->assertInertia(fn (Assert $page) => $page
                ->has('relatedOrders', 2)
                ->where('relatedOrders.0.id', $allocated->id)
                ->where('relatedOrders.1.id', $direct->id));
    }

    /** @return array{PurchaseRequest, PurchaseRequestItem, PurchaseRequestItem} */
    private function submittedRequest(string $storeCode = 'PP', string $specialName = 'Standing Flower'): array
    {
        $store = Store::factory()->create(['code' => $storeCode]);
        $unit = Unit::create(['name' => 'Piece '.$storeCode, 'symbol' => strtolower($storeCode), 'is_active' => true]);
        $category = ItemCategory::create(['name' => 'Category '.$storeCode, 'code' => $storeCode, 'is_active' => true]);
        $item = Item::create(['sku' => $storeCode.'-001', 'name' => 'Tissue '.$storeCode, 'item_category_id' => $category->id, 'unit_id' => $unit->id, 'is_active' => true]);
        $central = Store::centralStore() ?? Store::factory()->create(['code' => 'HO-JKT']);
        StoreStock::create(['store_id' => $central->id, 'item_id' => $item->id, 'quantity' => 10]);
        $request = PurchaseRequest::factory()->submitted()->create([
            'number' => 'REQ/'.$storeCode.'/'.now()->format('Y/m').'/0001',
            'store_id' => $store->id,
        ]);
        $stockLine = $request->items()->create([
            'type' => PurchaseRequestItemType::STOCK, 'item_id' => $item->id, 'unit_id' => $unit->id,
            'current_stock_snapshot' => 19, 'standard_stock_snapshot' => 68, 'suggested_quantity' => 49,
            'requested_quantity' => 10,
        ]);
        $specialLine = $request->items()->create([
            'type' => PurchaseRequestItemType::SPECIAL, 'name' => $specialName, 'unit_id' => $unit->id,
            'requested_quantity' => 2, 'reason' => 'Event',
        ]);

        return [$request, $stockLine, $specialLine];
    }
}
