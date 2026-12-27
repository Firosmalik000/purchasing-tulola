<?php

namespace App\Http\Controllers\Central;

use App\Enums\PurchaseOrderStatus;
use App\Enums\PurchaseRequestStatus;
use App\Http\Controllers\Controller;
use App\Models\PurchaseOrder;
use App\Models\PurchaseRequest;
use App\Models\PurchaseRequestItem;
use App\Services\CriticalStockService;
use Carbon\Carbon;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Inertia\Inertia;
use Inertia\Response;

class CentralDashboardController extends Controller
{
    public function __invoke(Request $request): Response
    {
        $selectedMonth = $request->integer('month', Carbon::now()->month);
        $selectedYear = $request->integer('year', Carbon::now()->year);

        if ($selectedMonth < 1 || $selectedMonth > 12) {
            $selectedMonth = Carbon::now()->month;
        }
        if ($selectedYear < 2020 || $selectedYear > 2035) {
            $selectedYear = Carbon::now()->year;
        }

        $targetDate = Carbon::createFromDate($selectedYear, $selectedMonth, 1);
        $monthStart = $targetDate->copy()->startOfMonth();
        $monthEnd = $targetDate->copy()->endOfMonth();

        // Current operational counts are independent of the analytics period.
        $pendingRequests = PurchaseRequest::query()
            ->where('status', PurchaseRequestStatus::SUBMITTED)
            ->count();

        $processedRequests = PurchaseRequest::query()
            ->where('status', PurchaseRequestStatus::PROCESSED)
            ->count();

        $activeOrders = PurchaseOrder::query()
            ->whereIn('status', [
                PurchaseOrderStatus::ORDERED,
                PurchaseOrderStatus::PARTIALLY_RECEIVED,
            ])
            ->count();

        $completedOrders = PurchaseOrder::query()
            ->where('status', PurchaseOrderStatus::COMPLETED)
            ->whereBetween('created_at', [$monthStart, $monthEnd])
            ->count();

        $criticalStockSummary = app(CriticalStockService::class)->getSummaryForUser($request->user());
        $request->attributes->set('critical_stock_summary', $criticalStockSummary);
        $stockAlerts = $criticalStockSummary['count'];

        // 6 Months Trend for Requests vs Completed PO up to selected period
        $trendStart = $targetDate->copy()->subMonths(5)->startOfMonth();
        $trendEnd = $monthEnd->copy();
        $monthExpr = DB::getDriverName() === 'sqlite'
            ? "strftime('%Y-%m', created_at)"
            : "DATE_FORMAT(created_at, '%Y-%m')";

        $reqTrendCounts = PurchaseRequest::query()
            ->where('status', '!=', PurchaseRequestStatus::DRAFT)
            ->whereBetween('created_at', [$trendStart, $trendEnd])
            ->selectRaw("{$monthExpr} as ym, COUNT(*) as total")
            ->groupByRaw($monthExpr)
            ->pluck('total', 'ym');

        $poTrendCounts = PurchaseOrder::query()
            ->where('status', PurchaseOrderStatus::COMPLETED)
            ->whereBetween('created_at', [$trendStart, $trendEnd])
            ->selectRaw("{$monthExpr} as ym, COUNT(*) as total")
            ->groupByRaw($monthExpr)
            ->pluck('total', 'ym');

        $monthlyTrend = [];
        for ($i = 5; $i >= 0; $i--) {
            $month = $targetDate->copy()->subMonths($i);
            $ym = $month->format('Y-m');

            $monthlyTrend[] = [
                'month' => $month->translatedFormat('M'),
                'requests' => (int) ($reqTrendCounts[$ym] ?? 0),
                'orders' => (int) ($poTrendCounts[$ym] ?? 0),
            ];
        }

        // Top 3 most frequently requested items across all stores for the selected period
        $topRequestedItems = PurchaseRequestItem::query()
            ->join('purchase_requests', 'purchase_requests.id', '=', 'purchase_request_items.purchase_request_id')
            ->leftJoin('items', 'items.id', '=', 'purchase_request_items.item_id')
            ->leftJoin('item_categories', 'item_categories.id', '=', 'items.item_category_id')
            ->leftJoin('units', 'units.id', '=', 'purchase_request_items.unit_id')
            ->whereNotIn('purchase_requests.status', [PurchaseRequestStatus::DRAFT, PurchaseRequestStatus::CANCELLED])
            ->whereBetween('purchase_requests.created_at', [$monthStart, $monthEnd])
            ->selectRaw("
                COALESCE(items.id, 0) as item_id,
                COALESCE(items.name, purchase_request_items.name) as item_name,
                COALESCE(items.sku, '-') as sku,
                COALESCE(item_categories.name, 'Lainnya') as category_name,
                COALESCE(units.symbol, 'pcs') as unit,
                COUNT(DISTINCT purchase_requests.id) as request_count,
                SUM(purchase_request_items.requested_quantity) as total_quantity
            ")
            ->groupByRaw("COALESCE(items.id, 0), COALESCE(items.name, purchase_request_items.name), COALESCE(items.sku, '-'), COALESCE(item_categories.name, 'Lainnya'), COALESCE(units.symbol, 'pcs')")
            ->orderByDesc('request_count')
            ->orderByDesc('total_quantity')
            ->orderBy('item_name')
            ->take(3)
            ->get()
            ->map(fn ($row) => [
                'item_id' => (int) $row->item_id,
                'name' => (string) $row->item_name,
                'sku' => (string) $row->sku,
                'category' => (string) $row->category_name,
                'unit' => (string) $row->unit,
                'request_count' => (int) $row->request_count,
                'total_quantity' => (int) $row->total_quantity,
            ]);

        $statusCounts = PurchaseRequest::query()
            ->whereBetween('created_at', [$monthStart, $monthEnd])
            ->selectRaw('status, COUNT(*) as total')
            ->groupBy('status')
            ->pluck('total', 'status');

        $requestStatusDist = collect(PurchaseRequestStatus::cases())
            ->map(fn ($status) => [
                'name' => $status->label(),
                'count' => (int) ($statusCounts[$status->value] ?? 0),
                'color' => match ($status) {
                    PurchaseRequestStatus::DRAFT => '#64748b',
                    PurchaseRequestStatus::SUBMITTED => '#f59e0b',
                    PurchaseRequestStatus::PROCESSED => '#6366f1',
                    PurchaseRequestStatus::REJECTED => '#ef4444',
                    PurchaseRequestStatus::CANCELLED => '#94a3b8',
                },
            ]);

        // Recent Requests (last 5, excluding drafts) in the period
        $recentRequests = PurchaseRequest::query()
            ->where('status', '!=', PurchaseRequestStatus::DRAFT)
            ->whereBetween('created_at', [$monthStart, $monthEnd])
            ->with(['store:id,name,code', 'requester:id,name'])
            ->latest()
            ->take(5)
            ->get(['id', 'number', 'store_id', 'requested_by', 'status', 'created_at']);

        // Recent POs (last 5) in the period
        $recentOrders = PurchaseOrder::query()
            ->whereBetween('created_at', [$monthStart, $monthEnd])
            ->with(['purchaseRequest.store:id,code,name', 'items.allocations.purchaseRequestItem.purchaseRequest.store:id,code,name'])
            ->latest()
            ->take(5)
            ->get(['id', 'number', 'purchase_request_id', 'status', 'order_date', 'expected_date'])
            ->map(function (PurchaseOrder $order) {
                $sources = $order->items->flatMap(fn ($item) => $item->allocations)
                    ->map(fn ($allocation) => $allocation->purchaseRequestItem?->purchaseRequest)
                    ->push($order->purchaseRequest)
                    ->filter()->unique('id')->sortBy('number')->values();

                return [
                    'id' => $order->id,
                    'number' => $order->number,
                    'status' => $order->status,
                    'sources' => $sources->map(fn ($source) => [
                        'number' => $source->number,
                        'store_code' => $source->store?->code,
                    ]),
                ];
            });

        return Inertia::render('central/dashboard', [
            'metrics' => [
                'pendingRequests' => $pendingRequests,
                'processedRequests' => $processedRequests,
                'activeOrders' => $activeOrders,
                'completedOrders' => $completedOrders,
                'stockAlerts' => $stockAlerts,
            ],
            'selectedPeriod' => [
                'month' => $selectedMonth,
                'year' => $selectedYear,
            ],
            'monthlyTrend' => $monthlyTrend,
            'topRequestedItems' => $topRequestedItems,
            'requestStatusDist' => $requestStatusDist,
            'recentRequests' => $recentRequests,
            'recentOrders' => $recentOrders,
        ]);
    }
}
