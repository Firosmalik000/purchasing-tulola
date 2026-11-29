<?php

namespace Tests\Feature\Central;

use App\Models\Item;
use App\Models\ItemCategory;
use App\Models\Store;
use App\Models\StoreStock;
use App\Models\StoreStockStandard;
use App\Models\Unit;
use App\Models\User;
use App\Services\InventoryStockReportService;
use Illuminate\Foundation\Testing\RefreshDatabase;
use PhpOffice\PhpSpreadsheet\Cell\Coordinate;
use PhpOffice\PhpSpreadsheet\IOFactory;
use Tests\TestCase;

class InventoryStockReportTest extends TestCase
{
    use RefreshDatabase;

    public function test_guest_cannot_access_inventory_report_routes(): void
    {
        $this->get(route('central.inventory.print'))->assertRedirect(route('login'));
        $this->get(route('central.inventory.pdf'))->assertRedirect(route('login'));
        $this->get(route('central.inventory.excel'))->assertRedirect(route('login'));
        $this->get(route('central.inventory.csv'))->assertRedirect(route('login'));
    }

    public function test_store_pic_cannot_access_central_inventory_reports(): void
    {
        $storeUser = User::factory()->storePic()->create();

        $this->actingAs($storeUser)->get(route('central.inventory.print'))->assertForbidden();
        $this->actingAs($storeUser)->get(route('central.inventory.pdf'))->assertForbidden();
        $this->actingAs($storeUser)->get(route('central.inventory.excel'))->assertForbidden();
        $this->actingAs($storeUser)->get(route('central.inventory.csv'))->assertForbidden();
    }

    public function test_central_admin_can_render_inventory_print_sheet(): void
    {
        [$store, $item] = $this->setupInventoryContext();
        $admin = User::factory()->centralAdmin()->create();

        $response = $this->actingAs($admin)->get(route('central.inventory.print'));

        $response->assertOk();
        $response->assertViewIs('pdf.inventory-stock');
        $response->assertViewHas('print', true);
        $response->assertViewHas('report');
        $response->assertSeeText('TULOLA');
        $response->assertSeeText($item->sku);
        $response->assertSeeText($item->name);
        $response->assertSeeText('Cetak Lembar');
    }

    public function test_central_admin_can_download_inventory_pdf(): void
    {
        [$store, $item] = $this->setupInventoryContext();
        $admin = User::factory()->centralAdmin()->create();

        $response = $this->actingAs($admin)->get(route('central.inventory.pdf'));

        $response->assertOk();
        $this->assertStringContainsString('application/pdf', $response->headers->get('Content-Type') ?? '');
        $this->assertStringContainsString('attachment;', $response->headers->get('Content-Disposition') ?? '');
        $this->assertStringContainsString('.pdf', $response->headers->get('Content-Disposition') ?? '');
        $this->assertStringStartsWith('%PDF', $response->getContent());
    }

    public function test_central_admin_can_export_inventory_excel(): void
    {
        [$store, $item] = $this->setupInventoryContext();
        $admin = User::factory()->centralAdmin()->create();

        $response = $this->actingAs($admin)->get(route('central.inventory.excel'));

        $response->assertOk();
        $this->assertStringContainsString('application/vnd.openxmlformats-officedocument.spreadsheetml.sheet', $response->headers->get('Content-Type') ?? '');
        $this->assertStringContainsString('.xlsx', $response->headers->get('Content-Disposition') ?? '');
    }

    public function test_central_admin_can_export_inventory_csv(): void
    {
        [$store, $item] = $this->setupInventoryContext();
        $admin = User::factory()->centralAdmin()->create();

        $response = $this->actingAs($admin)->get(route('central.inventory.csv'));

        $response->assertOk();
        $this->assertStringContainsString('text/csv', $response->headers->get('Content-Type') ?? '');
        $this->assertStringContainsString('.csv', $response->headers->get('Content-Disposition') ?? '');

        $content = $response->streamedContent();
        $this->assertStringContainsString($item->sku, $content);
        $this->assertStringContainsString($item->name, $content);
        $this->assertStringContainsString('TOTAL', $content);
    }

    public function test_inventory_report_search_filter_isolates_records(): void
    {
        [$store, $itemA] = $this->setupInventoryContext('SKU-ALPHA', 'Anting Mutiara');
        $itemB = Item::create([
            'sku' => 'SKU-BETA',
            'name' => 'Gelang Perak',
            'item_category_id' => $itemA->item_category_id,
            'unit_id' => $itemA->unit_id,
            'cost_price' => 200000,
            'is_active' => true,
        ]);

        $admin = User::factory()->centralAdmin()->create();

        $response = $this->actingAs($admin)->get(route('central.inventory.print', ['search' => 'Anting']));

        $response->assertOk();
        $response->assertSeeText('SKU-ALPHA');
        $response->assertDontSeeText('SKU-BETA');
    }

    public function test_filtered_inventory_summary_counts_only_exported_rows(): void
    {
        [$store, $item] = $this->setupInventoryContext();
        $actor = User::factory()->centralAdmin()->create();
        $service = app(InventoryStockReportService::class);

        foreach (['habis', 'kritis', 'aman'] as $status) {
            $report = $service->buildReportData(actor: $actor, statusFilter: $status);
            $this->assertSame([], $report['rows']);
            $this->assertSame(0, array_sum(array_intersect_key($report['summary'], array_flip([
                'count_habis', 'count_kritis', 'count_menipis', 'count_aman',
            ]))));
            $this->assertSame(0, $report['summary']['total_items']);
            $this->assertSame(0, $report['summary']['total_physical_qty']);
        }

        $report = $service->buildReportData(actor: $actor, categoryId: $item->item_category_id, statusFilter: 'restock');
        $this->assertSame(1, $report['summary']['count_menipis']);
        $this->assertSame(15, $report['summary']['total_physical_qty']);
        $this->assertSame(7500000, $report['summary']['total_valuation']);
        $this->actingAs($actor)->get(route('central.inventory.print', [
            'category_id' => $item->item_category_id, 'status' => 'restock',
        ]))->assertOk()->assertSee('Jewelry')->assertSee('Perlu Restock');
    }

    public function test_inventory_pdf_search_matches_screen_sku_and_name_scope(): void
    {
        $this->setupInventoryContext();
        $actor = User::factory()->centralAdmin()->create();
        $this->actingAs($actor)->get(route('central.inventory.print', ['search' => 'Jewelry']))
            ->assertOk()->assertViewHas('report', fn ($report) => $report['rows'] === []);
    }

    public function test_zero_store_standard_is_respected_by_inventory_export_status(): void
    {
        [$store, $item] = $this->setupInventoryContext();
        StoreStockStandard::where('store_id', $store->id)->where('item_id', $item->id)
            ->update(['standard_quantity' => 0]);

        $report = app(InventoryStockReportService::class)->buildReportData(statusFilter: 'aman');
        $this->assertCount(1, $report['rows']);
        $this->assertSame('AMAN', $report['rows'][0]['status']);
    }

    public function test_excel_preserves_authoritative_valuation_and_filter_context_including_empty_results(): void
    {
        [$store, $item] = $this->setupInventoryContext();
        StoreStock::where('store_id', $store->id)->where('item_id', $item->id)
            ->update(['quantity' => 3, 'average_unit_cost' => 333, 'total_value' => 1000]);
        $this->actingAs(User::factory()->centralAdmin()->create());

        foreach (['kritis' => 1, 'habis' => 0] as $status => $count) {
            $response = $this->get(route('central.inventory.excel', ['category_id' => $item->item_category_id, 'status' => $status]))->assertOk();
            $path = tempnam(sys_get_temp_dir(), 'inventory-excel-');
            try {
                file_put_contents($path, $response->streamedContent());
                $workbook = IOFactory::load($path);
                $sheet = $workbook->getActiveSheet();
                $range = Coordinate::rangeBoundaries($sheet->getAutoFilter()->getRange());
                $this->assertSame($count, $range[1][1] - $range[0][1]);
                $values = array_merge(...$sheet->toArray(null, true, false));
                $this->assertContains('JWL — Jewelry', $values);
                $this->assertContains($status === 'habis' ? 'Stok Habis' : 'Stok Kritis / Habis', $values);
                $this->assertContains('Purchasing Manager', $values);
                if ($count) {
                    $this->assertSame(1000, $sheet->getCell('K'.($range[0][1] + 1))->getValue());
                }
                foreach ($sheet->getCellCollection()->getCoordinates() as $coordinate) {
                    if ($sheet->getCell($coordinate)->getValue() === 'Total Valuasi') {
                        $row = $sheet->getCell($coordinate)->getRow();
                        if ($row > $range[1][1]) {
                            $this->assertSame($count ? 1000 : 0, $sheet->getCell('L'.$row)->getValue());
                        }
                    }
                }
                $workbook->disconnectWorksheets();
            } finally {
                unlink($path);
            }
        }
    }

    /**
     * @return array{Store, Item}
     */
    private function setupInventoryContext(string $sku = 'TL-RING-01', string $name = 'Cincin Emas Tulola'): array
    {
        $store = Store::query()->firstOrCreate(
            ['code' => 'HO-JKT'],
            ['name' => 'Head Office Jakarta (Gudang Pusat)', 'address' => 'Jakarta', 'is_active' => true]
        );

        $category = ItemCategory::firstOrCreate(
            ['code' => 'JWL'],
            ['name' => 'Jewelry', 'is_active' => true]
        );

        $unit = Unit::firstOrCreate(
            ['symbol' => 'pcs'],
            ['name' => 'Pieces', 'is_active' => true]
        );

        $item = Item::create([
            'sku' => $sku,
            'name' => $name,
            'item_category_id' => $category->id,
            'unit_id' => $unit->id,
            'cost_price' => 500000,
            'min_stock' => 5,
            'target_stock' => 20,
            'is_active' => true,
        ]);

        StoreStock::create([
            'store_id' => $store->id,
            'item_id' => $item->id,
            'quantity' => 15,
            'average_unit_cost' => 500000,
            'total_value' => 7500000,
        ]);

        StoreStockStandard::create([
            'store_id' => $store->id,
            'item_id' => $item->id,
            'standard_quantity' => 20,
            'min_quantity' => 5,
        ]);

        return [$store, $item];
    }
}
