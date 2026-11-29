<?php

namespace Tests\Feature;

use App\Models\ActivityLog;
use App\Models\PurchaseOrder;
use App\Models\PurchaseRequest;
use App\Models\Receipt;
use App\Models\Unit;
use App\Models\User;
use App\Services\PurchasingTimeline;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\DB;
use Inertia\Testing\AssertableInertia as Assert;
use Tests\TestCase;

class PurchasingTimelineTest extends TestCase
{
    use RefreshDatabase;

    public function test_order_detail_connects_all_allocated_requests_and_complete_lifecycle_in_chronological_order(): void
    {
        $admin = User::factory()->centralAdmin()->create();
        [$first, $second, $order] = $this->fixture($admin);
        $events = app(PurchasingTimeline::class)->forOrder($order);
        $documents = array_column($events, 'document');
        $this->assertContains($first->number, $documents);
        $this->assertContains($second->number, $documents);
        $this->assertContains('REC-ONE', $documents);
        $this->assertContains('REC-TWO', $documents);
        $titles = array_column($events, 'title');
        $this->assertSame('Permintaan Diajukan', $titles[0]);
        $this->assertLessThan(array_search('Draft order dibuat', $titles), array_search('Permintaan Disetujui', $titles));
        $this->assertContains('Order dikirim', $titles);
        $this->assertContains('Order diterima sebagian', $titles);
        $this->assertSame('Order selesai', end($titles));
        $times = array_column($events, 'occurred_at');
        $sorted = $times;
        sort($sorted);
        $this->assertSame($sorted, $times);
        $this->assertCount(count(array_unique(array_column($events, 'id'))), $events);
        $this->actingAs($admin)->get(route('central.orders.show', $order))
            ->assertOk()->assertInertia(fn (Assert $page) => $page->has('timeline', count($events)));
        $requestEvents = app(PurchasingTimeline::class)->forRequest($first);
        $this->assertContains('Order selesai', array_column($requestEvents, 'title'));
        $this->assertNotContains($second->number, array_column($requestEvents, 'document'));
    }

    public function test_store_scope_does_not_expose_other_request_receipt_or_receiving_actor(): void
    {
        $admin = User::factory()->centralAdmin()->create();
        [$first, $second, $order] = $this->fixture($admin);
        $events = app(PurchasingTimeline::class)->forOrder($order, $first->store_id);
        $documents = array_column($events, 'document');
        $this->assertContains($first->number, $documents);
        $this->assertNotContains($second->number, $documents);
        $this->assertContains('REC-ONE', $documents);
        $this->assertNotContains('REC-TWO', $documents);
        $last = end($events);
        $this->assertSame('Order selesai', $last['title']);
        $this->assertNull($last['actor']);
    }

    public function test_events_with_the_same_second_follow_workflow_order_without_inventing_missing_transitions(): void
    {
        $admin = User::factory()->centralAdmin()->create();
        [$first, , $order] = $this->fixture($admin);
        DB::table('activity_logs')->update(['created_at' => '2026-11-01 09:00:00']);
        DB::table('receipts')->update(['created_at' => '2026-11-01 09:00:00']);
        $titles = array_column(app(PurchasingTimeline::class)->forOrder($order), 'title');
        $this->assertLessThan(array_search('Order diterima sebagian', $titles), array_search('Order dikirim', $titles));
        $this->assertSame('Order selesai', end($titles));
        ActivityLog::query()->delete();
        $events = app(PurchasingTimeline::class)->forRequest($first);
        $this->assertNotContains('Order selesai', array_column($events, 'title'));
    }

    /** @return array{PurchaseRequest, PurchaseRequest, PurchaseOrder} */
    private function fixture(User $admin): array
    {
        $first = PurchaseRequest::factory()->submitted()->create();
        $second = PurchaseRequest::factory()->submitted()->create();
        $unit = Unit::create(['name' => 'Unit', 'symbol' => 'unit', 'is_active' => true]);
        $order = PurchaseOrder::factory()->create(['created_by' => $admin->id, 'created_at' => '2026-11-01 09:00:00']);
        foreach ([$first, $second] as $request) {
            $request->statusHistories()->create(['to_status' => 'SUBMITTED', 'changed_by' => $admin->id, 'created_at' => '2026-11-01 08:00:00'])->forceFill(['created_at' => '2026-11-01 08:00:00'])->save();
            $request->statusHistories()->create(['to_status' => 'PROCESSED', 'changed_by' => $admin->id, 'created_at' => '2026-11-01 08:30:00'])->forceFill(['created_at' => '2026-11-01 08:30:00'])->save();
            $line = $request->items()->create(['type' => 'SPECIAL', 'name' => 'Special', 'unit_id' => $unit->id, 'requested_quantity' => 1]);
            $item = $order->items()->create(['item_type' => 'SPECIAL', 'name' => 'Special', 'unit_id' => $unit->id, 'quantity' => 1]);
            $item->allocations()->create(['purchase_request_item_id' => $line->id, 'allocated_quantity' => 1]);
        }
        foreach (['ordered' => '10:00', 'partially_received' => '11:00', 'completed' => '12:00'] as $status => $time) {
            ActivityLog::create(['actor_id' => $admin->id, 'action' => 'purchase_order.'.$status, 'entity_type' => PurchaseOrder::class, 'entity_id' => $order->id,
                'created_at' => '2026-11-01 '.$time.':00'])->forceFill(['created_at' => '2026-11-01 '.$time.':00'])->save();
        }
        foreach ([[$first, 'REC-ONE', '10:59'], [$second, 'REC-TWO', '11:59']] as [$request, $number, $time]) {
            Receipt::create(['number' => $number, 'purchase_order_id' => $order->id, 'store_id' => $request->store_id,
                'received_by' => $admin->id, 'received_at' => '2026-11-01 '.$time.':00', 'status' => 'CONFIRMED', 'created_at' => '2026-11-01 '.$time.':00'])->forceFill(['created_at' => '2026-11-01 '.$time.':00'])->save();
        }

        return [$first, $second, $order];
    }
}
