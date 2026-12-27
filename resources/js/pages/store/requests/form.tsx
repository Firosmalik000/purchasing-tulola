import { ConfirmationPrompt } from '@/components/common/confirmation-modal';
import { DrawerBody, DrawerFooter } from '@/components/common/drawer';
import { FormDrawer, useDrawerReturnUrl } from '@/components/common/page-drawer';
import { RecordDateInput as DateInput, RecordForm as Form, RecordInput as Input, RecordSelect, RecordView } from '@/components/common/record-fields';
import InputError from '@/components/input-error';
import { Button } from '@/components/ui/button';
import { Head, Link, router } from '@inertiajs/react';
import {
    Calendar,
    FileText,
    Send
} from 'lucide-react';
import { useState } from 'react';
import { toast } from 'sonner';

import { Card, CardContent, CardHeader, CardTitle } from '@/components/ui/card';

import { Label } from '@/components/ui/label';
import { stockRequestQuantity } from '@/lib/stock-request-quantity';

import { SpecialItemsCard } from '@/features/purchase-requests/special-items-card';
import { StockItemsCard } from '@/features/purchase-requests/stock-items-card';
import type { Props, SpecialLine, SpecialTextField, StockLine } from '@/features/purchase-requests/types';

let nextKey = 1000;

export default function RequestForm({
    stores,
    selectedStoreId,
    items,
    units,
    purchaseRequest,
    readOnly = false,
    embedded = false,
}: Props) {
    const returnUrl = useDrawerReturnUrl(`/store/requests?store_id=${selectedStoreId}`);
    const Body = embedded ? 'div' : DrawerBody;
    const [stockLines, setStockLines] = useState<StockLine[]>(
        () =>
            purchaseRequest?.items
                .filter((line) => line.type === 'STOCK')
                .map((line) => ({
                    key: line.id,
                    item_id: String(line.item_id),
                    requested_quantity: readOnly ? String(line.requested_quantity) : stockRequestQuantity(
                        String(line.requested_quantity),
                        items.find((item) => item.id === line.item_id)
                            ?.central_stock ?? 0,
                    ),
                })) ?? [],
    );
    const [specialLines, setSpecialLines] = useState<SpecialLine[]>(
        () =>
            purchaseRequest?.items
                .filter((line) => line.type === 'SPECIAL')
                .map((line) => ({
                    key: line.id,
                    existing_item_id: line.id,
                    name: line.name ?? '',
                    description: line.description ?? '',
                    sample_image_url: line.sample_image_url,
                    unit_id: String(line.unit_id),
                    requested_quantity: String(Number(line.requested_quantity)),
                    required_date: line.required_date?.slice(0, 10) ?? '',
                    reason: line.reason ?? '',
                })) ?? [],
    );

    const [confirmOpen, setConfirmOpen] = useState(false);
    const [submitting, setSubmitting] = useState(false);
    const [submitError, setSubmitError] = useState('');
    const [submitAction, setSubmitAction] = useState<'draft' | 'submit'>(
        'draft',
    );

    const action = purchaseRequest
        ? `/store/requests/${purchaseRequest.id}`
        : '/store/requests';

    const handleBeforeSubmit = () => {
        const unavailable = stockLines.find((line) =>
            line.item_id && (items.find((item) =>
                String(item.id) === line.item_id,
            )?.central_stock ?? 0) <= 0,
        );
        if (unavailable) {
            toast.error('Jumlah barang tidak tersedia untuk diajukan. Pilih barang lain atau hapus barisnya.', {
                id: 'validation-error-toast',
            });
            return false;
        }

        if (submitAction === 'submit' && !confirmOpen) { setSubmitError(''); setConfirmOpen(true); return false; }
        return true;
    };

    const updateStock = (
        key: number,
        field: keyof Omit<StockLine, 'key'>,
        value: string,
    ) => setStockLines((lines) => lines.map((line) => {
            if (line.key !== key) return line;
            const itemId = field === 'item_id' ? value : line.item_id;
            const otherUsed = lines.reduce((sum, row) => {
                if (row.key === key || row.item_id !== itemId) return sum;
                const qty = Number.parseInt(row.requested_quantity, 10);
                return sum + (Number.isFinite(qty) && qty > 0 ? qty : 0);
            }, 0);
            const available = Math.max(0, (items.find((item) =>
                String(item.id) === itemId,
            )?.central_stock ?? 0) - otherUsed);
            return {
                ...line,
                item_id: itemId,
                requested_quantity: stockRequestQuantity(
                    field === 'requested_quantity' ? value : line.requested_quantity,
                    available,
                ),
            };
        }));

    const updateSpecial = (
        key: number,
        field: SpecialTextField,
        value: string,
    ) =>
        setSpecialLines((lines) =>
            lines.map((line) =>
                line.key === key ? { ...line, [field]: value } : line,
            ),
        );

    const previewSampleImage = (key: number, file?: File) => {
        if (!file) return;

        const reader = new FileReader();
        reader.onload = () =>
            setSpecialLines((lines) =>
                lines.map((line) =>
                    line.key === key
                        ? {
                              ...line,
                              sample_image_url:
                                  typeof reader.result === 'string'
                                      ? reader.result
                                      : line.sample_image_url,
                          }
                        : line,
                ),
            );
        reader.readAsDataURL(file);
    };

    const totalStockQty = stockLines.reduce((sum, line) => {
        const qty = Number.parseInt(line.requested_quantity, 10);
        return sum + (Number.isFinite(qty) && qty > 0 ? qty : 0);
    }, 0);
    const totalSpecialQty = specialLines.reduce((sum, line) => {
        const qty = Number.parseInt(line.requested_quantity, 10);
        return sum + (Number.isFinite(qty) && qty > 0 ? qty : 0);
    }, 0);
    const totalLineCount = stockLines.length + specialLines.length;
    const totalUnitCount = totalStockQty + totalSpecialQty;

    return (
        <>
            {!embedded && <Head
                title={
                    purchaseRequest
                        ? `Edit ${purchaseRequest.number}`
                        : 'Buat Permintaan Barang'
                }
            />}
            <RecordView readOnly={readOnly}>
                <FormDrawer embedded={embedded} title={purchaseRequest ? `${readOnly ? "Detail" : "Edit"} ${purchaseRequest.number}` : "Permintaan Baru"} returnUrl={returnUrl}>


                    <Form
                        id="save-purchase-request"
                        action={action}
                        method="post"
                        encType="multipart/form-data"
                        className={embedded ? "space-y-3.5" : "flex min-h-0 flex-1 flex-col"}
                        onBefore={handleBeforeSubmit}
                        onStart={() => setSubmitting(true)} onFinish={() => setSubmitting(false)} onError={(errors) => setSubmitError(Object.values(errors)[0] || 'Pengajuan gagal.')}
                        onSuccess={() => { setConfirmOpen(false); if (submitAction === "draft" && returnUrl !== "/store/requests") router.get(returnUrl, {}, { preserveScroll: true }); }}
                    >
                        {({ processing, errors }) => (
                            <>
                                <Body className="space-y-3.5">
                                    <Input
                                        type="hidden"
                                        name="action"
                                        value={submitAction}
                                    />
                                    {purchaseRequest && (
                                        <Input
                                            type="hidden"
                                            name="_method"
                                            value="put"
                                        />
                                    )}
                                    {/* General Information Card */}
                                    <Card className="gap-0 border-border/70 py-0 shadow-2xs">
                                        <CardHeader className="border-b border-border/40 px-4 py-2.5">
                                            <div className="flex items-center gap-2">
                                                <FileText className="size-3.5 text-primary" />
                                                <CardTitle className="text-xs font-semibold">
                                                    Informasi Dokumen
                                                </CardTitle>
                                            </div>
                                        </CardHeader>
                                        <CardContent className="grid gap-3 p-3.5 md:grid-cols-3">
                                            <div className="space-y-1">
                                                <Label className="flex h-4 items-center text-xs font-medium text-foreground">
                                                    Toko Cabang
                                                </Label>
                                                <RecordSelect
                                                    name="store_id"
                                                    value={selectedStoreId}
                                                    disabled={Boolean(purchaseRequest)}
                                                    onChange={(event) =>
                                                        router.get(
                                                            '/store/requests/create',
                                                            {
                                                                store_id:
                                                                    event.target.value,
                                                            },
                                                        )
                                                    }
                                                    className="form-select-custom h-8.5 w-full rounded-md border border-input bg-background px-2.5 text-xs"
                                                >
                                                    {stores.map((store) => (
                                                        <option
                                                            key={store.id}
                                                            value={store.id}
                                                        >
                                                            {store.code} — {store.name}
                                                        </option>
                                                    ))}
                                                </RecordSelect>
                                                {purchaseRequest && (
                                                    <Input
                                                        type="hidden"
                                                        name="store_id"
                                                        value={selectedStoreId}
                                                    />
                                                )}
                                                <InputError message={errors.store_id} />
                                            </div>

                                            <div className="space-y-1">
                                                <Label
                                                    htmlFor="required_date"
                                                    className="flex h-4 items-center gap-1.5 text-xs font-medium text-foreground"
                                                >
                                                    <Calendar className="size-3.5 text-muted-foreground" />
                                                    Target Tanggal
                                                </Label>
                                                <DateInput
                                                    id="required_date"
                                                    name="required_date"
                                                    className="h-8.5 text-xs"
                                                    defaultValue={
                                                        purchaseRequest?.required_date?.slice(
                                                            0,
                                                            10,
                                                        ) ?? ''
                                                    }
                                                />
                                                <InputError
                                                    message={errors.required_date}
                                                />
                                            </div>

                                            <div className="space-y-1">
                                                <Label
                                                    htmlFor="notes"
                                                    className="flex h-4 items-center text-xs font-medium text-foreground"
                                                >
                                                    Catatan (opsional)
                                                </Label>
                                                <Input
                                                    id="notes"
                                                    name="notes"
                                                    className="h-8.5 text-xs"
                                                    defaultValue={
                                                        purchaseRequest?.notes ?? ''
                                                    }
                                                    placeholder="Contoh: Persiapan pameran"
                                                />
                                            </div>
                                        </CardContent>
                                    </Card>

                                    <StockItemsCard
                                        stockLines={stockLines}
                                        items={items}
                                        errors={errors}
                                        setStockLines={setStockLines}
                                        updateStock={updateStock}
                                        createKey={() => nextKey++}
                                    />

                                    <SpecialItemsCard
                                        specialLines={specialLines}
                                        units={units}
                                        errors={errors}
                                        setSpecialLines={setSpecialLines}
                                        updateSpecial={updateSpecial}
                                        previewSampleImage={previewSampleImage}
                                        createKey={() => nextKey++}
                                    />

                                    {/* Action Bar */}
                                </Body>{!readOnly && <DrawerFooter>
                                    <div className="flex flex-wrap items-center gap-3">
                                        <Button variant="outline" asChild>
                                            <Link href={returnUrl}>Tutup</Link>
                                        </Button>
                                        {totalLineCount > 0 && (
                                            <span className="text-xs text-muted-foreground tabular-nums">
                                                Total: <strong className="font-semibold text-foreground">{totalLineCount} item</strong>
                                                {totalUnitCount > 0 ? ` · ${totalUnitCount} unit` : ''}
                                            </span>
                                        )}
                                    </div>
                                    <Button
                                    type="submit"
                                    variant="secondary"
                                    disabled={processing}
                                    onClick={() => {
                                        setSubmitAction('draft');
                                    }}
                                >
                                    {processing && submitAction === 'draft'
                                        ? 'Menyimpan...'
                                        : purchaseRequest
                                          ? 'Simpan Perubahan'
                                          : 'Simpan Draft'}
                                </Button>
                                    <Button
                                    type="submit"
                                    disabled={processing}
                                    className="font-medium"
                                    onClick={() => {
                                        setSubmitAction('submit');
                                    }}
                                >
                                    <Send className="mr-1.5 size-4" />
                                    {processing && submitAction === 'submit'
                                        ? 'Mengajukan...'
                                        : 'Ajukan'}
                                </Button>
                                </DrawerFooter>}
                            </>
                        )}
                    </Form>
                </FormDrawer>
            </RecordView>
            <ConfirmationPrompt open={confirmOpen} onOpenChange={setConfirmOpen} title="Ajukan Permintaan?" description={<p>Permintaan akan diajukan ke kantor pusat dan mencadangkan stok barang yang diminta.</p>} busy={submitting} confirmLabel="Ajukan" formId="save-purchase-request" error={submitError} />
        </>
    );
}

RequestForm.layout = {
    breadcrumbs: [
        { title: 'Portal Toko', href: '/store/dashboard' },
        { title: 'Permintaan (PR)', href: '/store/requests' },
        { title: 'Form', href: '#' },
    ],
};
