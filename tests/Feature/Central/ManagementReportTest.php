<?php

namespace Tests\Feature\Central;

use App\Enums\ManagementReportType;
use App\Enums\PurchaseOrderStatus;
use App\Enums\PurchaseRequestItemStatus;
use App\Enums\PurchaseRequestItemType;
use App\Enums\PurchaseRequestStatus;
use App\Enums\StockMovementType;
use App\Enums\UserRole;
use App\Models\Item;
use App\Models\ItemCategory;
use App\Models\PurchaseOrder;
use App\Models\PurchaseOrderItem;
use App\Models\PurchaseRequest;
use App\Models\PurchaseRequestItem;
use App\Models\Receipt;
use App\Models\StockMovement;
use App\Models\Store;
use App\Models\StoreStock;
use App\Models\StoreStockStandard;
use App\Models\Unit;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Inertia\Testing\AssertableInertia as Assert;
use PhpOffice\PhpSpreadsheet\Cell\Coordinate;
use PhpOffice\PhpSpreadsheet\IOFactory;
use Tests\TestCase;

class ManagementReportTest extends TestCase
{
    use RefreshDatabase;

    public function test_management_report_screen_uses_actual_transactions_and_derived_store_distribution(): void
    {
        [$user, $order] = $this->reportScenario();

        $this->actingAs($user)->get(route('central.reports.index', [
            'report' => ManagementReportType::PURCHASING_REQUEST->value,
            'date_from' => now()->startOfMonth()->toDateString(),
            'date_to' => now()->toDateString(),
        ]))->assertOk()->assertInertia(fn (Assert $page) => $page
            ->component('central/reports/index')
            ->has('reportTypes', count(ManagementReportType::cases()))
            ->where('report.period_label', 'Tanggal Order')
            ->where('report.context.Dasar Periode', 'Tanggal Order')
            ->where('report.context.Cakupan Toko', 'Semua Toko')
            ->where('report.context.Toko Bertransaksi', '2 toko')
            ->where('report.context.Dokumen Sumber', '1 PO · 3 PR')
            ->missing('report.context.Requisitioner')
            ->missing('report.context.Ship To')
            ->where('report.rows.0.stock', 10)
            ->where('report.rows.0.standard_stock', 20)
            ->where('report.rows.0.remarks', 'PP 2, PIM 4')
            ->where('report.rows.1.stock', '-')
            ->where('report.rows.1.standard_stock', '-'));
    }

    public function test_management_report_purchasing_request_consolidates_monthly_orders_when_order_id_is_not_specified(): void
    {
        [$user, $order, $pp] = $this->reportScenario();
        $pim = Store::query()->where('code', 'PIM')->firstOrFail();
        $unit = Unit::query()->firstOrFail();
        $item = Item::query()->where('sku', 'ATK-001')->firstOrFail();
        $requester = User::query()->where('name', 'Store Requester')->firstOrFail();

        $secondOrder = PurchaseOrder::factory()->create([
            'number' => 'ORD/2026/10/0011',
            'order_date' => now()->toDateString(),
            'status' => PurchaseOrderStatus::ORDERED,
            'created_by' => $user->id,
        ]);
        $extraPpRequest = $this->requestLine($pp, $requester, $unit, $item, 3, 3, 5);
        $extraOrderLine = $this->orderLine($secondOrder, $unit, PurchaseRequestItemType::STOCK, $item, null, 3);
        $extraOrderLine->allocations()->create(['purchase_request_item_id' => $extraPpRequest->id, 'allocated_quantity' => 3]);

        $this->actingAs($user)->get(route('central.reports.index', [
            'report' => ManagementReportType::PURCHASING_REQUEST->value,
        ]))->assertOk()->assertInertia(fn (Assert $page) => $page
            ->component('central/reports/index')
            ->where('filters.date_from', now()->startOfMonth()->toDateString())
            ->where('filters.date_to', now()->endOfMonth()->toDateString())
            ->where('report.context.Cakupan Toko', 'Semua Toko')
            ->where('report.context.Dokumen Sumber', '2 PO · 4 PR')
            ->missing('report.context.Ship To')
            ->where('report.rows.0.item', 'Pulpen')
            ->where('report.rows.0.quantity', 9)
            ->where('report.rows.0.remarks', 'PP 5, PIM 4')
            ->where('report.rows.0.stock', 10)
            ->where('report.rows.0.standard_stock', 20)
            ->where('report.rows.1.item', 'Display Acrylic')
            ->where('report.rows.1.quantity', 1)
            ->where('report.rows.1.remarks', 'PP 1'));

        $this->actingAs($user)->get(route('central.reports.index', [
            'report' => 'purchasing-request', 'order_id' => $secondOrder->id,
        ]))->assertOk()->assertInertia(fn (Assert $page) => $page
            ->has('report.rows', 1)
            ->where('report.rows.0.quantity', 3)
            ->where('report.context.Dokumen Sumber', '1 PO · 1 PR'));
    }

    public function test_purchasing_recap_selected_store_only_counts_its_allocations_and_requests(): void
    {
        [$user] = $this->reportScenario();
        $pim = Store::query()->where('code', 'PIM')->firstOrFail();
        $parameters = ['report' => 'purchasing-request', 'store_id' => $pim->id];

        $this->actingAs($user)->get(route('central.reports.index', $parameters))
            ->assertOk()->assertInertia(fn (Assert $page) => $page
            ->where('report.context.Cakupan Toko', 'PIM — Pondok Indah Mall')
            ->where('report.context.Toko Bertransaksi', '1 toko')
            ->where('report.context.Dokumen Sumber', '1 PO · 1 PR')
            ->where('report.context.Jenis Barang', 'Stok Reguler')
            ->missing('report.context.Requisitioner')
            ->has('report.rows', 1)
            ->where('report.rows.0.quantity', 4)
            ->where('report.rows.0.remarks', 'PIM 4')
            ->where('report.summary.1.value', '4'));

        $this->actingAs($user)->get(route('central.reports.print', $parameters))
            ->assertOk()->assertSee('PIM — Pondok Indah Mall')->assertSee('1 PO · 1 PR')
            ->assertSee('PIM 4')->assertDontSee('PP 2')->assertDontSee('Requisitioner');
        $this->actingAs($user)->get(route('central.reports.pdf', $parameters))
            ->assertOk()->assertHeader('content-type', 'application/pdf');
    }

    public function test_empty_recap_still_identifies_selected_store_and_period(): void
    {
        [$user] = $this->reportScenario();
        $store = Store::factory()->create(['code' => 'EMPTY', 'name' => 'Tanpa Transaksi']);
        $this->actingAs($user)->get(route('central.reports.index', [
            'report' => 'purchasing-request', 'store_id' => $store->id,
        ]))->assertOk()->assertInertia(fn (Assert $page) => $page
            ->where('report.context.Cakupan Toko', 'EMPTY — Tanpa Transaksi')
            ->where('report.context.Toko Bertransaksi', '0 toko')
            ->where('report.context.Dokumen Sumber', '0 PO · 0 PR')
            ->where('report.context.Jenis Barang', '—')
            ->where('report.context.Periode', now()->startOfMonth()->format('d/m/Y').' - '.now()->endOfMonth()->format('d/m/Y'))
            ->has('report.rows', 0));
    }

    public function test_recap_category_filter_excludes_unrelated_requests_from_header(): void
    {
        [$user] = $this->reportScenario();
        $category = ItemCategory::query()->where('code', 'ATK')->firstOrFail();
        $this->actingAs($user)->get(route('central.reports.index', [
            'report' => 'purchasing-request', 'category_id' => $category->id,
        ]))->assertOk()->assertInertia(fn (Assert $page) => $page
            ->where('report.context.Cakupan Toko', 'Semua Toko')
            ->where('report.context.Toko Bertransaksi', '2 toko')
            ->where('report.context.Dokumen Sumber', '1 PO · 2 PR')
            ->where('report.context.Jenis Barang', 'Stok Reguler')
            ->has('report.rows', 1)
            ->where('report.rows.0.quantity', 6));
    }

    public function test_combined_store_and_category_filters_do_not_count_orders_with_no_matching_line(): void
    {
        [$user, , $pp] = $this->reportScenario();
        $pim = Store::query()->where('code', 'PIM')->firstOrFail();
        $unit = Unit::query()->firstOrFail();
        $item = Item::query()->where('sku', 'ATK-001')->firstOrFail();
        $requester = User::query()->where('name', 'Store Requester')->firstOrFail();
        $otherCategory = ItemCategory::create(['name' => 'Other', 'code' => 'OTHER', 'is_active' => true]);
        $otherItem = Item::create(['sku' => 'OTHER-001', 'name' => 'Other Item', 'item_category_id' => $otherCategory->id, 'unit_id' => $unit->id, 'is_active' => true]);
        $order = PurchaseOrder::factory()->create(['order_date' => now()->toDateString(), 'status' => PurchaseOrderStatus::ORDERED, 'created_by' => $user->id]);
        foreach ([[$pp, $item], [$pim, $otherItem]] as [$store, $orderedItem]) {
            $requestLine = $this->requestLine($store, $requester, $unit, $orderedItem, 2, 2, 5);
            $line = $this->orderLine($order, $unit, PurchaseRequestItemType::STOCK, $orderedItem, null, 2);
            $line->allocations()->create(['purchase_request_item_id' => $requestLine->id, 'allocated_quantity' => 2]);
        }
        $this->actingAs($user)->get(route('central.reports.index', [
            'report' => 'purchasing-request', 'store_id' => $pim->id, 'category_id' => $item->item_category_id,
        ]))->assertOk()->assertInertia(fn (Assert $page) => $page
            ->where('report.context.Dokumen Sumber', '1 PO · 1 PR')
            ->has('report.rows', 1)
            ->where('report.rows.0.quantity', 4)
            ->where('report.rows.0.remarks', 'PIM 4'));
    }

    public function test_every_phase_ten_report_type_renders(): void
    {
        [$user] = $this->reportScenario();

        foreach (ManagementReportType::cases() as $type) {
            $this->actingAs($user)->get(route('central.reports.index', [
                'report' => $type->value,
                'date_from' => now()->startOfMonth()->toDateString(),
                'date_to' => now()->toDateString(),
            ]))->assertOk()->assertInertia(fn (Assert $page) => $page
                ->where('report.type', $type->value)
                ->has('report.columns'));

            $this->actingAs($user)->get(route('central.reports.print', ['report' => $type->value]))
                ->assertOk()->assertSee('TULOLA')->assertSee('PT. NAPAK TILAS SENI')
                ->assertDontSee($type->description());
        }
    }

    public function test_report_filters_validate_dates_and_limit_store_data(): void
    {
        [$user, , $primaryStore] = $this->reportScenario();

        $this->actingAs($user)->get(route('central.reports.index', [
            'report' => ManagementReportType::STOCK_BY_STORE->value,
            'store_id' => $primaryStore->id,
        ]))->assertOk()->assertInertia(fn (Assert $page) => $page
            ->has('report.rows', 1)
            ->where('report.rows.0.store', 'PP - Plaza Permata'));

        $this->actingAs($user)->get(route('central.reports.index', [
            'date_from' => '2026-10-10', 'date_to' => '2026-10-01',
        ]))->assertSessionHasErrors('date_to');
    }

    public function test_print_pdf_and_excel_exports_share_the_report_contract(): void
    {
        [$user, $order] = $this->reportScenario();
        $parameters = [
            'report' => ManagementReportType::PURCHASING_REQUEST->value,
            'order_id' => $order->id,
            'date_from' => now()->startOfMonth()->toDateString(),
            'date_to' => now()->toDateString(),
        ];

        $this->actingAs($user)->get(route('central.reports.print', $parameters))
            ->assertOk()->assertSee('Rekap Distribusi Purchasing')->assertSee('Semua Toko')->assertDontSee('Requisitioner')->assertSee('PP 2, PIM 4');

        $pdf = $this->actingAs($user)->get(route('central.reports.pdf', $parameters));
        $pdf->assertOk()->assertHeader('content-type', 'application/pdf');
        $this->assertStringStartsWith('%PDF-', $pdf->getContent());

        $excel = $this->actingAs($user)->get(route('central.reports.excel', $parameters));
        $excel->assertOk()->assertHeader('content-type', 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
        $this->assertStringStartsWith('PK', $excel->streamedContent());
    }

    public function test_order_document_preserves_all_consolidated_store_and_request_sources(): void
    {
        [$user, $order] = $this->reportScenario();
        $sourceNumbers = $order->items->flatMap->allocations
            ->map(fn ($allocation) => $allocation->purchaseRequestItem->purchaseRequest->number)
            ->unique()->values()->all();

        $response = $this->actingAs($user)->get(route('central.orders.print', $order))->assertOk();
        $response->assertSee('PP — Plaza Permata')->assertSee('PIM — Pondok Indah Mall');
        foreach ($sourceNumbers as $number) {
            $response->assertSee($number);
        }
        $response->assertViewHas('order', fn ($data) => $data['total_ordered'] === 7 && $data['total_received'] === 1);
    }

    public function test_only_authorized_central_roles_can_view_or_export_reports(): void
    {
        $management = User::factory()->create(['role' => UserRole::MANAGEMENT]);
        $purchasing = User::factory()->create(['role' => UserRole::PURCHASING]);
        $storePic = User::factory()->create(['role' => UserRole::STORE_PIC]);

        $this->actingAs($management)->get(route('central.reports.index'))->assertOk();
        $this->actingAs($purchasing)->get(route('central.reports.pdf'))->assertOk();
        $this->actingAs($storePic)->get(route('central.reports.index'))->assertForbidden();
        $this->actingAs($storePic)->get(route('central.reports.excel'))->assertForbidden();
    }

    public function test_all_report_types_honor_empty_store_and_category_scopes(): void
    {
        [$user] = $this->reportScenario();
        $store = Store::factory()->create();
        $category = ItemCategory::create(['code' => 'EMPTY', 'name' => 'Empty', 'is_active' => true]);
        foreach (ManagementReportType::cases() as $type) {
            foreach (['store_id' => $store->id, 'category_id' => $category->id] as $key => $value) {
                $this->actingAs($user)->get(route('central.reports.index', ['report' => $type->value, $key => $value]))
                    ->assertOk()->assertInertia(fn (Assert $page) => $page->where('report.type', $type->value)->where('report.rows', fn ($rows) => $rows->isEmpty(), $type->value.' '.$key));
            }
        }
    }

    public function test_every_report_export_contains_all_filtered_rows_and_matching_context(): void
    {
        [$user, , $store] = $this->reportScenario();
        foreach (ManagementReportType::cases() as $type) {
            foreach ([null, $store->id] as $storeId) {
                $parameters = ['report' => $type->value, 'store_id' => $storeId, 'page' => 2, 'per_page' => 1];
                $expected = [];
                $this->actingAs($user)->get(route('central.reports.index', $parameters))
                    ->assertOk()->assertInertia(function (Assert $page) use (&$expected): void {
                        $page->where('report', function ($report) use (&$expected): bool {
                            $expected = $report->toArray();

                            return true;
                        });
                    });
                $print = $this->actingAs($user)->get(route('central.reports.print', $parameters))->assertOk();
                $print->assertSee($expected['context']['Cakupan Toko']);
                foreach ($expected['rows'] as $row) {
                    foreach ($expected['columns'] as $column) {
                        if ($column['format'] === 'text') {
                            $print->assertSee((string) ($row[$column['key']] ?? '—'));
                        }
                    }
                }
                $excel = $this->actingAs($user)->get(route('central.reports.excel', $parameters))->assertOk();
                $path = tempnam(sys_get_temp_dir(), 'report-contract-');
                $this->assertNotFalse($path);
                try {
                    file_put_contents($path, $excel->streamedContent());
                    $spreadsheet = IOFactory::load($path);
                    $sheet = $spreadsheet->getActiveSheet();
                    $lastColumn = Coordinate::stringFromColumnIndex(count($expected['columns']));
                    $range = Coordinate::rangeBoundaries($sheet->getAutoFilter()->getRange());
                    $headerRow = $range[0][1];
                    $this->assertSame('A'.$headerRow.':'.$lastColumn.($headerRow + count($expected['rows'])), $sheet->getAutoFilter()->getRange());
                    foreach ($expected['rows'] as $index => $row) {
                        foreach ($expected['columns'] as $columnIndex => $column) {
                            $value = $row[$column['key']] ?? '';
                            $numeric = in_array($column['format'], ['currency', 'quantity', 'integer'], true) && is_numeric($value);
                            $this->assertSame($numeric ? (int) $value : (string) $value, $sheet->getCell([$columnIndex + 1, $headerRow + $index + 1])->getValue());
                        }
                    }
                    $this->assertContains($expected['context']['Cakupan Toko'], array_merge(...$sheet->toArray(null, true, false)));
                    $spreadsheet->disconnectWorksheets();
                } finally {
                    unlink($path);
                }
            }
        }
    }

    public function test_outstanding_and_order_reports_scope_consolidated_allocations_to_selected_store(): void
    {
        [$user, $order, $pp] = $this->reportScenario();
        $this->actingAs($user)->get(route('central.reports.index', ['report' => 'outstanding-order', 'store_id' => $pp->id]))
            ->assertOk()->assertInertia(fn (Assert $page) => $page
            ->where('report.rows.0.ordered', 2)
            ->where('report.rows.0.received', '1')
            ->where('report.rows.0.outstanding', '1'));
        $this->actingAs($user)->get(route('central.reports.index', ['report' => 'order', 'store_id' => $pp->id]))
            ->assertOk()->assertInertia(fn (Assert $page) => $page
            ->where('report.rows.0.number', $order->number)
            ->where('report.rows.0.store', 'PP'));
    }

    public function test_pagination_does_not_truncate_filtered_report_totals_or_exports(): void
    {
        [$user, $order] = $this->reportScenario();
        $parameters = [
            'report' => ManagementReportType::PURCHASING_REQUEST->value,
            'order_id' => $order->id,
            'date_from' => now()->startOfMonth()->toDateString(),
            'date_to' => now()->toDateString(),
            'page' => 2,
            'per_page' => 1,
        ];

        $this->actingAs($user)->get(route('central.reports.index', $parameters))
            ->assertOk()->assertInertia(fn (Assert $page) => $page
            ->has('report.rows', 2)
            ->where('report.rows.0.quantity', 6)
            ->where('report.rows.1.quantity', 1)
            ->where('report.summary.1.value', '7')
            ->missing('filters.page')
            ->missing('filters.per_page'));

        $this->actingAs($user)->get(route('central.reports.print', $parameters))
            ->assertOk()->assertSee('Pulpen')->assertSee('Display Acrylic')->assertSee('PP 2, PIM 4');

        $excel = $this->actingAs($user)->get(route('central.reports.excel', $parameters));
        $excel->assertOk();
        $path = tempnam(sys_get_temp_dir(), 'report-pagination-');
        $this->assertNotFalse($path);
        try {
            file_put_contents($path, $excel->streamedContent());
            $spreadsheet = IOFactory::load($path);
            $sheet = $spreadsheet->getActiveSheet();
            $range = Coordinate::rangeBoundaries($sheet->getAutoFilter()->getRange());
            $this->assertSame(2, $range[1][1] - $range[0][1]);
            $this->assertSame('Pulpen', $sheet->getCell('B'.($range[0][1] + 1))->getValue());
            $this->assertSame('Display Acrylic', $sheet->getCell('B'.($range[0][1] + 2))->getValue());
            $cells = array_merge(...$sheet->toArray(null, true, false));
            $this->assertContains('Cakupan Toko', $cells);
            $this->assertContains('Semua Toko', $cells);
            $this->assertContains('Total Qty Terdistribusi', $cells);
            $this->assertContains(7, $cells);
            $spreadsheet->disconnectWorksheets();
        } finally {
            unlink($path);
        }
    }

    /** @return array{User, PurchaseOrder, Store} */
    private function reportScenario(): array
    {
        $user = User::factory()->centralAdmin()->create(['name' => 'Central Buyer']);
        $requester = User::factory()->create(['name' => 'Store Requester']);
        $unit = Unit::create(['name' => 'Piece', 'symbol' => 'pcs', 'is_active' => true]);
        $category = ItemCategory::create(['name' => 'ATK', 'code' => 'ATK', 'is_active' => true]);
        $item = Item::create(['sku' => 'ATK-001', 'name' => 'Pulpen', 'item_category_id' => $category->id, 'unit_id' => $unit->id, 'is_active' => true]);
        $pp = Store::factory()->create(['code' => 'PP', 'name' => 'Plaza Permata']);
        $pim = Store::factory()->create(['code' => 'PIM', 'name' => 'Pondok Indah Mall']);
        $first = $this->requestLine($pp, $requester, $unit, $item, 2, 3, 5);
        $second = $this->requestLine($pim, $requester, $unit, $item, 4, 4, 6);
        $special = $this->requestLine($pp, $requester, $unit, null, 1, null, null, 'Display Acrylic');
        $order = PurchaseOrder::factory()->create([
            'number' => 'ORD/2026/10/0010', 'order_date' => now()->toDateString(),
            'status' => PurchaseOrderStatus::ORDERED, 'created_by' => $user->id,
        ]);
        $stockOrderLine = $this->orderLine($order, $unit, PurchaseRequestItemType::STOCK, $item, null, 6);
        $stockOrderLine->allocations()->create(['purchase_request_item_id' => $first->id, 'allocated_quantity' => 2]);
        $stockOrderLine->allocations()->create(['purchase_request_item_id' => $second->id, 'allocated_quantity' => 4]);
        $specialOrderLine = $this->orderLine($order, $unit, PurchaseRequestItemType::SPECIAL, null, 'Display Acrylic', 1);
        $specialOrderLine->allocations()->create(['purchase_request_item_id' => $special->id, 'allocated_quantity' => 1]);

        StoreStock::create(['store_id' => $pp->id, 'item_id' => $item->id, 'quantity' => 3]);
        StoreStock::create(['store_id' => $pim->id, 'item_id' => $item->id, 'quantity' => 4]);
        StoreStockStandard::create(['store_id' => $pp->id, 'item_id' => $item->id, 'standard_quantity' => 5]);
        StoreStockStandard::create(['store_id' => $pim->id, 'item_id' => $item->id, 'standard_quantity' => 6]);
        $central = Store::factory()->create(['code' => 'HO-JKT', 'name' => 'Head Office Jakarta']);
        StoreStock::create(['store_id' => $central->id, 'item_id' => $item->id, 'quantity' => 10]);
        StoreStockStandard::create(['store_id' => $central->id, 'item_id' => $item->id, 'standard_quantity' => 20]);
        StockMovement::create(['store_id' => $pp->id, 'item_id' => $item->id, 'previous_quantity' => 1, 'new_quantity' => 3, 'quantity_difference' => 2, 'movement_type' => StockMovementType::MANUAL_UPDATE, 'reason' => 'Stock opname', 'created_by' => $user->id]);
        $receipt = Receipt::create(['number' => 'RCV/2026/10/0001', 'purchase_order_id' => $order->id, 'store_id' => $pp->id, 'received_by' => $requester->id, 'received_at' => now(), 'status' => 'CONFIRMED']);
        $receipt->items()->create(['purchase_order_item_id' => $stockOrderLine->id, 'purchase_request_item_id' => $first->id, 'ordered_quantity' => 2, 'received_quantity' => 1]);

        return [$user, $order, $pp];
    }

    private function requestLine(Store $store, User $requester, Unit $unit, ?Item $item, float $quantity, ?float $stock, ?float $standard, ?string $name = null): PurchaseRequestItem
    {
        $request = PurchaseRequest::factory()->create(['store_id' => $store->id, 'requested_by' => $requester->id, 'status' => PurchaseRequestStatus::PROCESSED, 'processed_at' => now()]);

        return $request->items()->create([
            'type' => $item ? PurchaseRequestItemType::STOCK : PurchaseRequestItemType::SPECIAL,
            'item_id' => $item?->id, 'name' => $name, 'unit_id' => $unit->id,
            'current_stock_snapshot' => $stock, 'standard_stock_snapshot' => $standard,
            'requested_quantity' => $quantity, 'approved_quantity' => $quantity,
            'status' => PurchaseRequestItemStatus::APPROVED,
        ]);
    }

    private function orderLine(PurchaseOrder $order, Unit $unit, PurchaseRequestItemType $type, ?Item $item, ?string $name, float $quantity): PurchaseOrderItem
    {
        return $order->items()->create([
            'item_type' => $type, 'item_id' => $item?->id, 'name' => $name, 'unit_id' => $unit->id,
            'quantity' => $quantity,
        ]);
    }
}
