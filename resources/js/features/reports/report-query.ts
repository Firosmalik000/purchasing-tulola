import type { ReportFilters } from '@/types/report';

/** Only server-supported filters belong in exports; table pagination is local. */
export function reportFilterQuery(filters: ReportFilters) {
    const query = new URLSearchParams();
    for (const key of ['report', 'date_from', 'date_to', 'store_id', 'category_id', 'order_id'] as const) {
        const value = filters[key];
        if (value !== null && value !== '') query.set(key, String(value));
    }
    return query.toString();
}
