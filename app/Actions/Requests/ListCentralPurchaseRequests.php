<?php

namespace App\Actions\Requests;

use App\Enums\PurchaseRequestStatus;
use App\Models\PurchaseRequest;
use Illuminate\Contracts\Pagination\LengthAwarePaginator;
use Illuminate\Database\Eloquent\Builder;

class ListCentralPurchaseRequests
{
    /**
     * @param  array<string, mixed>  $filters
     * @return LengthAwarePaginator<int, PurchaseRequest>
     */
    public function handle(array $filters): LengthAwarePaginator
    {
        $status = (string) ($filters['status'] ?? '');

        return $this->baseQuery($filters)
            ->with(['store:id,code,name', 'requester:id,name'])
            ->withCount('items')
            ->when($status !== '' && $status !== 'ALL', fn ($query) => $query->where('status', $status))
            ->latest()
            ->paginate((int) ($filters['per_page'] ?? 15))
            ->withQueryString();
    }

    /**
     * @param  array<string, mixed>  $filters
     * @return array<string, int>
     */
    public function statusCounts(array $filters): array
    {
        $rows = $this->baseQuery($filters)
            ->selectRaw('status, COUNT(*) as total')
            ->groupBy('status')
            ->pluck('total', 'status');

        $counts = [
            'ALL' => 0,
        ];

        foreach (PurchaseRequestStatus::cases() as $status) {
            if ($status === PurchaseRequestStatus::DRAFT) {
                continue;
            }
            $value = (int) ($rows[$status->value] ?? 0);
            $counts[$status->value] = $value;
            $counts['ALL'] += $value;
        }

        return $counts;
    }

    /**
     * @param  array<string, mixed>  $filters
     * @return Builder<PurchaseRequest>
     */
    private function baseQuery(array $filters): Builder
    {
        $keyword = trim((string) ($filters['keyword'] ?? ''));

        return PurchaseRequest::query()
            ->where('status', '!=', PurchaseRequestStatus::DRAFT)
            ->when($filters['store_id'] ?? null, fn ($query, $storeId) => $query->where('store_id', $storeId))
            ->when($filters['type'] ?? null, fn ($query, $type) => $query->whereHas('items', fn ($items) => $items->where('type', $type)))
            ->when($filters['date_from'] ?? null, fn ($query, $date) => $query->whereDate('created_at', '>=', $date))
            ->when($filters['date_to'] ?? null, fn ($query, $date) => $query->whereDate('created_at', '<=', $date))
            ->when($keyword !== '', fn ($query) => $query->where(fn ($search) => $search
                ->where('number', 'like', "%{$keyword}%")
                ->orWhereHas('store', fn ($stores) => $stores->where('code', 'like', "%{$keyword}%")->orWhere('name', 'like', "%{$keyword}%"))
                ->orWhereHas('requester', fn ($users) => $users->where('name', 'like', "%{$keyword}%"))
                ->orWhereHas('items', fn ($items) => $items->where('name', 'like', "%{$keyword}%")->orWhereHas('item', fn ($masterItems) => $masterItems->where('sku', 'like', "%{$keyword}%")->orWhere('name', 'like', "%{$keyword}%")))));
    }
}
