import { Form, Link } from '@inertiajs/react';
import { useState } from 'react';
import InputError from '@/components/input-error';
import { Button } from '@/components/ui/button';
import { DateRangePicker } from '@/components/ui/date-range-picker';
import { Label } from '@/components/ui/label';
import type { CategoryOption, ReportData, ReportFilters, StoreOption } from '@/types/report';

type Props = { report: ReportData; filters: ReportFilters; stores: StoreOption[]; categories: CategoryOption[] };

export function ReportFilterPanel({ report, filters, stores, categories }: Props) {
    const [dateFrom, setDateFrom] = useState(filters.date_from);
    const [dateTo, setDateTo] = useState(filters.date_to);
    const [dateError, setDateError] = useState('');
    return (
            <Form action="/central/reports" method="get" options={{ preserveState: true, preserveScroll: true }} className="rounded-lg border border-border bg-muted/20 p-3" onBefore={() => {
                if (!report.is_snapshot && dateFrom && dateTo && dateTo < dateFrom) {
                    setDateError('Tanggal akhir harus sama dengan atau setelah tanggal awal.');
                    return false;
                }
                setDateError('');
                return true;
            }}>
                {({ errors, processing }) => <>
                    <div className="grid grid-cols-2 items-start gap-3 lg:grid-cols-4">
                        <input type="hidden" name="view" value="report" />
                        <input type="hidden" name="report" value={report.type} />
                        {filters.order_id !== null && <input type="hidden" name="order_id" value={filters.order_id} />}
                        {!report.is_snapshot && <div className="col-span-2 space-y-1">
                            <Label htmlFor="report-date-range">Rentang Tanggal</Label>
                            <DateRangePicker id="report-date-range" value={{ from: dateFrom, to: dateTo }} onChange={(range) => { setDateFrom(range.from); setDateTo(range.to); setDateError(''); }} disabled={processing} />
                            <InputError message={errors.date_from || dateError || errors.date_to} />
                        </div>}
                        <div className="space-y-1"><Label htmlFor="report-store">Toko</Label>
                            <select id="report-store" name="store_id" defaultValue={filters.store_id ?? ''} disabled={processing} className="form-select-custom h-8 w-full text-xs">
                                <option value="">Semua Toko</option>{stores.map((store) => <option key={store.id} value={store.id}>{store.code} — {store.name}</option>)}
                            </select><InputError message={errors.store_id} />
                        </div>
                        <div className="space-y-1"><Label htmlFor="report-category">Kategori Barang</Label>
                            <select id="report-category" name="category_id" defaultValue={filters.category_id ?? ''} disabled={processing} className="form-select-custom h-8 w-full text-xs">
                                <option value="">Semua Kategori</option>{categories.map((category) => <option key={category.id} value={category.id}>{category.code} — {category.name}</option>)}
                            </select><InputError message={errors.category_id} />
                        </div>
                    </div>
                    <div className="mt-3 flex justify-end gap-2">
                        <Button type="button" variant="ghost" size="sm" asChild><Link href={`/central/reports?report=${report.type}&view=report`} preserveState preserveScroll>Reset</Link></Button>
                        <Button type="submit" size="sm" disabled={processing}>{processing ? 'Menerapkan...' : 'Terapkan'}</Button>
                    </div>
                </>}
            </Form>
    );
}
