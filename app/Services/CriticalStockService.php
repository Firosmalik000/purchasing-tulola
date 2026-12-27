<?php

namespace App\Services;

use App\Models\Store;
use App\Models\User;
use Illuminate\Support\Facades\DB;

class CriticalStockService
{
    /**
     * @return array{count: int, items: array<int, array<string, mixed>>}
     */
    public function getSummaryForUser(?User $user, int $limit = 8): array
    {
        if (! $user) {
            return ['count' => 0, 'items' => []];
        }

        $isStore = $user->role->value === 'STORE_PIC';

        // Cabang tidak ada tracking stok (hanya request & receive)
        if ($isStore) {
            return ['count' => 0, 'items' => []];
        }

        // Data & tracking stok murni hanya untuk Gudang Pusat (Head Office)
        $centralStore = Store::centralStore();
        if (! $centralStore) {
            return ['count' => 0, 'items' => []];
        }

        $storeId = (int) $centralStore->id;
        $currentExpr = 'COALESCE(ss.quantity, 0)';
        $minExpr = 'COALESCE(std.min_quantity, items.min_stock, 0)';
        $targetExpr = "CASE WHEN std.standard_quantity IS NOT NULL AND std.standard_quantity > 0 THEN std.standard_quantity ELSE COALESCE(items.target_stock, {$minExpr}) END";
        $deficitExpr = "CASE WHEN ({$targetExpr}) > ({$currentExpr}) THEN ({$targetExpr}) - ({$currentExpr}) ELSE 0 END";

        $baseQuery = DB::table('items')
            ->leftJoin('store_stocks as ss', function ($join) use ($storeId): void {
                $join->on('ss.item_id', '=', 'items.id')
                    ->where('ss.store_id', '=', $storeId);
            })
            ->leftJoin('store_stock_standards as std', function ($join) use ($storeId): void {
                $join->on('std.item_id', '=', 'items.id')
                    ->where('std.store_id', '=', $storeId);
            })
            ->where('items.is_active', true)
            ->whereRaw("({$minExpr}) > 0 AND ({$currentExpr}) <= ({$minExpr})");

        $count = (int) (clone $baseQuery)->count('items.id');

        if ($limit <= 0 || $count === 0) {
            return [
                'count' => $count,
                'items' => [],
            ];
        }

        $rows = $baseQuery
            ->leftJoin('units', 'units.id', '=', 'items.unit_id')
            ->select([
                'items.id as item_id',
                'items.name',
                'items.sku',
                'units.symbol as unit',
            ])
            ->selectRaw("({$currentExpr}) as current_stock")
            ->selectRaw("({$minExpr}) as min_stock")
            ->selectRaw("({$targetExpr}) as target_stock")
            ->selectRaw("({$deficitExpr}) as deficit")
            ->orderByDesc('deficit')
            ->orderBy('items.id')
            ->limit($limit)
            ->get();

        $items = $rows->map(fn (object $row): array => [
            'item_id' => (int) $row->item_id,
            'name' => (string) $row->name,
            'sku' => (string) $row->sku,
            'unit' => (string) ($row->unit ?? 'pcs'),
            'store_id' => $centralStore->id,
            'store_code' => $centralStore->code,
            'store_name' => $centralStore->name,
            'current_stock' => (int) $row->current_stock,
            'min_stock' => (int) $row->min_stock,
            'target_stock' => (int) $row->target_stock,
            'deficit' => (int) $row->deficit,
        ])->all();

        return [
            'count' => $count,
            'items' => $items,
        ];
    }
}
