<?php

namespace App\Services;

use App\Enums\PurchaseRequestStatus;
use App\Models\PurchaseOrder;
use App\Models\PurchaseRequest;
use Illuminate\Support\Carbon;
use Illuminate\Support\Facades\DB;

class PurchasingTimeline
{
    /** @return list<array{id: string, title: string, occurred_at: string, actor: ?string, document: string, notes: ?string}> */
    public function forOrder(PurchaseOrder $order, ?int $storeId = null): array
    {
        $requestIds = DB::table('purchase_order_request_items as allocation')
            ->join('purchase_order_items as item', 'item.id', '=', 'allocation.purchase_order_item_id')
            ->join('purchase_request_items as line', 'line.id', '=', 'allocation.purchase_request_item_id')
            ->where('item.purchase_order_id', $order->id)->pluck('line.purchase_request_id')->all();
        if ($order->purchase_request_id !== null) {
            $requestIds[] = $order->purchase_request_id;
        }

        return $this->events($requestIds, [$order->id], $storeId);
    }

    /** @return list<array{id: string, title: string, occurred_at: string, actor: ?string, document: string, notes: ?string}> */
    public function forRequest(PurchaseRequest $request, ?int $storeId = null): array
    {
        $orderIds = PurchaseOrder::query()->where(fn ($query) => $query
            ->where('purchase_request_id', $request->id)
            ->orWhereHas('items.allocations.purchaseRequestItem', fn ($line) => $line->where('purchase_request_id', $request->id)))
            ->pluck('id')->all();

        return $this->events([$request->id], $orderIds, $storeId);
    }

    /**
     * @param  array<int, int>  $requestIds
     * @param  array<int, int>  $orderIds
     * @return list<array{id: string, title: string, occurred_at: string, actor: ?string, document: string, notes: ?string}>
     */
    private function events(array $requestIds, array $orderIds, ?int $storeId): array
    {
        $events = [];
        $histories = DB::table('purchase_request_status_histories as history')
            ->join('purchase_requests as request', 'request.id', '=', 'history.purchase_request_id')
            ->leftJoin('users as actor', 'actor.id', '=', 'history.changed_by')
            ->whereIn('request.id', $requestIds)
            ->when($storeId !== null, fn ($query) => $query->where('request.store_id', $storeId))
            ->whereNotIn('history.to_status', ['ORDERED', 'COMPLETED'])
            ->where(fn ($query) => $query->whereNull('history.notes')->orWhere('history.notes', '!=', 'Order internal dibatalkan.'))
            ->get(['history.*', 'request.number', 'actor.name as actor_name']);
        foreach ($histories as $history) {
            $status = PurchaseRequestStatus::tryFrom($history->to_status);
            $events[] = ['id' => 'request-'.$history->id, 'title' => 'Permintaan '.($status?->label() ?? $history->to_status),
                'occurred_at' => $history->created_at, 'actor' => $history->actor_name, 'document' => $history->number, 'notes' => $history->notes];
        }

        $orders = DB::table('purchase_orders as orders')->leftJoin('users as actor', 'actor.id', '=', 'orders.created_by')
            ->whereIn('orders.id', $orderIds)->get(['orders.*', 'actor.name as actor_name']);
        $labels = ['purchase_order.ordered' => 'Order dikirim', 'purchase_order.cancelled' => 'Order dibatalkan',
            'purchase_order.partially_received' => 'Order diterima sebagian', 'purchase_order.completed' => 'Order selesai', 'purchase_order.updated' => 'Order diperbarui'];
        $logs = DB::table('activity_logs as log')->leftJoin('users as actor', 'actor.id', '=', 'log.actor_id')
            ->where('log.entity_type', PurchaseOrder::class)->whereIn('log.entity_id', $orderIds)
            ->whereIn('log.action', array_keys($labels))->get(['log.*', 'actor.name as actor_name']);
        foreach ($orders as $order) {
            $events[] = ['id' => 'order-'.$order->id, 'title' => 'Draft order dibuat', 'occurred_at' => $order->created_at,
                'actor' => $order->actor_name, 'document' => $order->number, 'notes' => null];
            foreach ($logs->where('entity_id', $order->id) as $log) {
                $values = json_decode($log->new_values ?? '{}', true);
                $notes = is_array($values) && is_string($values['notes'] ?? null) ? $values['notes'] : null;
                $events[] = ['id' => 'order-log-'.$log->id, 'title' => $labels[$log->action], 'occurred_at' => $log->created_at,
                    'actor' => $storeId !== null && in_array($log->action, ['purchase_order.partially_received', 'purchase_order.completed'], true) ? null : $log->actor_name, 'document' => $order->number, 'notes' => $notes];
            }
        }
        $receipts = DB::table('receipts as receipt')->leftJoin('users as actor', 'actor.id', '=', 'receipt.received_by')
            ->join('stores as store', 'store.id', '=', 'receipt.store_id')->whereIn('receipt.purchase_order_id', $orderIds)
            ->where('receipt.status', 'CONFIRMED')->when($storeId !== null, fn ($query) => $query->where('receipt.store_id', $storeId))
            ->get(['receipt.*', 'actor.name as actor_name', 'store.name as store_name']);
        $receivedQuantities = DB::table('receipt_items')->whereIn('receipt_id', $receipts->pluck('id'))
            ->groupBy('receipt_id')->selectRaw('receipt_id, SUM(received_quantity) as total')->pluck('total', 'receipt_id');
        foreach ($receipts as $receipt) {
            $events[] = ['id' => 'receipt-'.$receipt->id, 'title' => 'Penerimaan dikonfirmasi · '.$receipt->store_name,
                'occurred_at' => $receipt->created_at, 'actor' => $receipt->actor_name, 'document' => $receipt->number, 'notes' => 'Total diterima: '.($receivedQuantities[$receipt->id] ?? 0).' unit.'.($receipt->notes ? ' '.$receipt->notes : '')];
        }
        $rank = fn (array $event): int => match (true) {
            str_starts_with($event['id'], 'request-') => 0,
            str_starts_with($event['id'], 'receipt-') => 3,
            $event['title'] === 'Draft order dibuat' => 1,
            $event['title'] === 'Order diterima sebagian' => 4,
            $event['title'] === 'Order selesai' => 5,
            default => 2,
        };
        usort($events, fn (array $a, array $b) => strcmp($a['occurred_at'], $b['occurred_at'])
            ?: ($rank($a) <=> $rank($b)) ?: strnatcmp($a['id'], $b['id']));

        return array_map(function (array $event): array {
            $event['occurred_at'] = Carbon::parse($event['occurred_at'])->toIso8601String();

            return $event;
        }, $events);
    }
}
