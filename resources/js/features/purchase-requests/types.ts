import type { CatalogItem } from '@/components/store/catalog-item-select';

export type Store = { id: number; code: string; name: string };
export type Unit = { id: number; name: string; symbol: string };
export type Item = CatalogItem;
export type RequestItem = {
    id: number;
    type: 'STOCK' | 'SPECIAL';
    item_id: number | null;
    name: string | null;
    description: string | null;
    sample_image_url: string | null;
    unit_id: number;
    requested_quantity: number;
    required_date: string | null;
    reason: string | null;
};
export type PurchaseRequest = {
    id: number;
    number: string;
    store_id: number;
    required_date: string | null;
    notes: string | null;
    items: RequestItem[];
};
export type StockLine = { key: number; item_id: string; requested_quantity: string };
export type SpecialLine = {
    key: number;
    existing_item_id: number | null;
    name: string;
    description: string;
    sample_image_url: string | null;
    unit_id: string;
    requested_quantity: string;
    required_date: string;
    reason: string;
};
export type SpecialTextField =
    | 'name'
    | 'description'
    | 'unit_id'
    | 'requested_quantity'
    | 'required_date'
    | 'reason';
export type Props = {
    stores: Store[];
    selectedStoreId: number;
    items: Item[];
    units: Unit[];
    purchaseRequest: PurchaseRequest | null;
    readOnly?: boolean;
    embedded?: boolean;
};
