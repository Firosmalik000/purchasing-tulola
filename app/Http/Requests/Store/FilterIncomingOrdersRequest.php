<?php

namespace App\Http\Requests\Store;

use App\Enums\PurchaseOrderStatus;
use App\Enums\UserRole;
use Illuminate\Foundation\Http\FormRequest;
use Illuminate\Validation\Rule;

class FilterIncomingOrdersRequest extends FormRequest
{
    public function authorize(): bool
    {
        return $this->user()->role === UserRole::STORE_PIC;
    }

    /** @return array<string, array<mixed>> */
    public function rules(): array
    {
        return [
            'store_id' => ['nullable', 'integer'],
            'status' => ['nullable', Rule::in([
                'ALL',
                PurchaseOrderStatus::DRAFT->value,
                PurchaseOrderStatus::ORDERED->value,
                PurchaseOrderStatus::PARTIALLY_RECEIVED->value,
                PurchaseOrderStatus::COMPLETED->value,
                PurchaseOrderStatus::CANCELLED->value,
            ])],
            'keyword' => ['nullable', 'string', 'max:100'],
            'date_from' => ['nullable', 'date'],
            'date_to' => ['nullable', 'date', 'after_or_equal:date_from'],
        ];
    }

    public function messages(): array
    {
        return [
            'date_from.date' => 'Format tanggal awal tidak valid.',
            'date_to.date' => 'Format tanggal akhir tidak valid.',
            'date_to.after_or_equal' => 'Tanggal akhir harus sama dengan atau setelah tanggal awal.',
            'keyword.max' => 'Kata kunci pencarian maksimal 100 karakter.',
        ];
    }
}
