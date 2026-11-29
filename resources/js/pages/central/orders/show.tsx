import { TimelineCard, type TimelineEvent } from '@/components/common/timeline';
import { ConfirmationBody, ConfirmationContent, ConfirmationFooter, ConfirmationHeader, ConfirmationModal, ConfirmationTitle } from '@/components/common/confirmation-modal';
import { Table, TableBody, TableCell, TableFooter, TableHead, TableHeader, TableRow } from '@/components/ui/table';
import { Drawer } from '@/components/common/drawer';
import { OrderStatusBadge } from '@/components/common/order-status-badge';
import { PageDrawer } from '@/components/common/page-drawer';
import { RecordDateInput, RecordTextarea, RecordView } from '@/components/common/record-fields';
import {
    WorkflowStepper,
    getPurchaseOrderSteps,
} from '@/components/common/workflow-stepper';
import InputError from '@/components/input-error';
import { Badge } from '@/components/ui/badge';
import { Button } from '@/components/ui/button';
import { Card, CardContent, CardHeader, CardTitle } from '@/components/ui/card';
import { DocumentActions } from '@/components/common/document-actions';

import { formatQuantity } from '@/lib/utils';
import { orderDestination } from '@/features/orders/order-destination';
import { Head, Link, useForm } from '@inertiajs/react';
import {
    Ban,
    Calendar,
    CheckCircle2,
    Clock,
    FileText,
    Pencil,
    Store,
    Truck
} from 'lucide-react';
import { useState } from 'react';
import { toast } from 'sonner';

type Allocation = {
    id: number;
    allocated_quantity: number;
    purchase_request_item: {
        purchase_request: {
            id?: number;
            number: string;
            store: { code: string; name: string };
        };
    };
};

type OrderItem = {
    id: number;
    item_type: 'STOCK' | 'SPECIAL';
    item: { sku: string; name: string } | null;
    name: string | null;
    unit: { symbol: string; name?: string };
    quantity: number;
    allocations: Allocation[];
};

type ReceiptItem = {
    id: number;
    purchase_order_item_id?: number;
    received_quantity: number;
};

type Receipt = {
    id: number;
    number: string;
    received_at: string;
    notes: string | null;
    status: string;
    store?: { code: string; name: string } | null;
    receiver?: { id: number; name: string } | null;
    items?: ReceiptItem[];
};

type Order = {
    id: number;
    number: string;
    status: string;
    order_date: string;
    expected_date: string | null;
    notes: string | null;
    creator?: { id: number; name: string } | null;
    purchase_request?: {
        id: number;
        number: string;
        store: { code: string; name: string };
        items?: {
            id: number;
            type: string;
            name: string | null;
            status: string | null;
            approved_quantity: number | null;
            bank_quantity?: number | null;
            requested_quantity: number;
            unit?: { symbol: string };
        }[];
    } | null;
    items: OrderItem[];
    receipts?: Receipt[];
};

type Props = {
    purchaseOrder: Order;
    timeline: TimelineEvent[];
    canUpdate: boolean;
    canPlace: boolean;
    canCancel: boolean;
};

function formatDate(dateStr: string | null | undefined): string {
    if (!dateStr) return '—';
    try {
        return new Date(dateStr).toLocaleDateString('id-ID', {
            day: 'numeric',
            month: 'long',
            year: 'numeric',
        });
    } catch {
        return dateStr;
    }
}

function formatDateTime(dateStr: string | null | undefined): string {
    if (!dateStr) return '—';
    try {
        return new Date(dateStr).toLocaleString('id-ID', {
            day: 'numeric',
            month: 'short',
            year: 'numeric',
            hour: '2-digit',
            minute: '2-digit',
        });
    } catch {
        return dateStr;
    }
}

export default function OrderShow({
    purchaseOrder,
    timeline = [],
    canUpdate,
    canPlace,
    canCancel,
}: Props) {
    const [editOpen, setEditOpen] = useState(false);
    const [placeOpen, setPlaceOpen] = useState(false);
    const [cancelOpen, setCancelOpen] = useState(false);

    const editForm = useForm({
        expected_date: purchaseOrder.expected_date
            ? purchaseOrder.expected_date.slice(0, 10)
            : '',
        notes: purchaseOrder.notes ?? '',
    });

    const placeForm = useForm({});
    const cancelForm = useForm({});

    function handleEditSubmit(e: React.FormEvent) {
        e.preventDefault();
        editForm.put(`/central/orders/${purchaseOrder.id}`, {
            preserveScroll: true,
            onSuccess: () => { editForm.setDefaults(); setEditOpen(false); },
        });
    }

    function handlePlaceSubmit(e: React.FormEvent) {
        e.preventDefault();
        placeForm.post(`/central/orders/${purchaseOrder.id}/place`, {
            preserveScroll: true,
            onSuccess: () => {
                setPlaceOpen(false);
                toast.success(
                    `Order ${purchaseOrder.number} berhasil dikirim ke toko.`,
                );
            },
            onError: (errors) => {
                const message =
                    (errors.error as string) ||
                    (Object.values(errors)[0] as string) ||
                    'Gagal mengirim order.';
                toast.error(message);
            },
        });
    }

    function handleCancelSubmit(e: React.FormEvent) {
        e.preventDefault();
        cancelForm.post(`/central/orders/${purchaseOrder.id}/cancel`, {
            preserveScroll: true,
            onSuccess: () => setCancelOpen(false),
        });
    }

    const totalItemsCount = purchaseOrder.items.length;
    const totalQuantityCount = purchaseOrder.items.reduce(
        (acc, item) => acc + Number(item.quantity || 0),
        0,
    );
    const totalReceivedQuantityCount = purchaseOrder.items.reduce(
        (acc, item) => {
            const received = (purchaseOrder.receipts ?? []).reduce(
                (sum, receipt) => {
                    const itemSum = (receipt.items ?? [])
                        .filter((ri) => ri.purchase_order_item_id === item.id)
                        .reduce(
                            (s, ri) => s + Number(ri.received_quantity || 0),
                            0,
                        );
                    return sum + itemSum;
                },
                0,
            );
            return acc + received;
        },
        0,
    );

    const targetStore = orderDestination(
        purchaseOrder.items.flatMap((item) => item.allocations.map((allocation) => allocation.purchase_request_item.purchase_request.store)),
        purchaseOrder.purchase_request?.store,
    );

    const deferredSpecialItems = (
        purchaseOrder.purchase_request?.items ?? []
    ).filter(
        (item) =>
            item.type === 'SPECIAL' &&
            (item.status === 'BANK_PERMINTAAN' ||
                (item.status === 'PARTIALLY_APPROVED' &&
                    Number(item.bank_quantity ?? 0) > 0)),
    );

    return (
        <>
            <Head title={`Order ${purchaseOrder.number} — Tulola Purchasing`} />
            <RecordView readOnly={!editOpen}>
                <PageDrawer
                    title={purchaseOrder.number}
                    description={<OrderStatusBadge status={purchaseOrder.status} />}
                    returnUrl="/central/orders"
                    footerClassName="justify-between [&_button]:max-sm:flex-none"
                    footer={
                        <div className="ml-auto flex min-w-0 flex-wrap items-center justify-end gap-1.5 sm:gap-2 print:hidden">
                            {editOpen ? (
                                <>
                                    <Button type="button" size="sm" variant="outline" disabled={editForm.processing} onClick={() => { editForm.reset(); editForm.clearErrors(); setEditOpen(false); }}>
                                        Batal Edit
                                    </Button>
                                    <Button type="submit" size="sm" form="edit-order" disabled={editForm.processing}>
                                        {editForm.processing ? 'Menyimpan...' : 'Simpan Perubahan'}
                                    </Button>
                                </>
                            ) : (
                                <>
                                    {canUpdate && (
                                        <Button type="button" variant="outline" size="sm" onClick={() => setEditOpen(true)}>
                                            <Pencil className="hidden size-3.5 sm:block" />
                                            Edit
                                        </Button>
                                    )}
                                    {canCancel && (
                                        <Button type="button" variant="outline" size="sm" onClick={() => setCancelOpen(true)} className="border-destructive/30 text-destructive hover:bg-destructive/10 hover:text-destructive">
                                            <Ban className="hidden size-3.5 sm:block" />
                                            Batalkan
                                        </Button>
                                    )}
                                    {canPlace && (
                                        <Button type="button" size="sm" onClick={() => setPlaceOpen(true)}>
                                            <Truck className="hidden size-3.5 sm:block" />
                                            Kirim
                                        </Button>
                                    )}
                                </>
                            )}
                        </div>
                    }
                >
                    <div className="flex justify-end print:hidden">
                        <DocumentActions printUrl={`/central/orders/${purchaseOrder.id}/print`} pdfUrl={`/central/orders/${purchaseOrder.id}/pdf`} pdfNewTab />
                    </div>
                    <form id="edit-order" onSubmit={handleEditSubmit} />
                    {/* Header Section */}


                    {/* Workflow Stepper */}
                    <div className="print:hidden">
                    <WorkflowStepper
                        steps={getPurchaseOrderSteps(purchaseOrder.status)}
                    />
                </div>

                    {/* Summary Metadata Card */}
                    <Card className="border-border/70 shadow-xs">
                        <CardContent className="grid grid-cols-1 divide-y divide-border/60 p-0 sm:grid-cols-2 sm:divide-y-0 sm:divide-x lg:grid-cols-4">
                            <div className="flex items-center gap-3 p-3 sm:p-3.5">
                            <div className="flex size-8 shrink-0 items-center justify-center rounded-lg bg-amber-500/10 text-amber-600 dark:text-amber-400">
                                <Store className="size-4" />
                            </div>
                            <div className="min-w-0 flex-1">
                                <p className="text-[11px] font-medium text-muted-foreground">
                                    Toko Tujuan
                                </p>
                                <p
                                    className="truncate text-xs font-semibold text-foreground"
                                    title={
                                        targetStore
                                            ? `${targetStore.code} — ${targetStore.name}`
                                            : 'Internal / Pusat'
                                    }
                                >
                                    {targetStore
                                        ? `${targetStore.code} — ${targetStore.name}`
                                        : 'Internal / Pusat'}
                                </p>
                            </div>
                        </div>

                            <div className="flex items-center gap-3 p-3 sm:p-3.5">
                            <div className="flex size-8 shrink-0 items-center justify-center rounded-lg bg-blue-500/10 text-blue-600 dark:text-blue-400">
                                <FileText className="size-4" />
                            </div>
                            <div className="min-w-0 flex-1">
                                <p className="text-[11px] font-medium text-muted-foreground">
                                    Sumber Permintaan (PR)
                                </p>
                                {purchaseOrder.purchase_request ? (
                                    <Link
                                        href={`/central/requests/${purchaseOrder.purchase_request.id}`}
                                        title={purchaseOrder.purchase_request.number}
                                        className="block truncate font-mono text-xs font-semibold text-primary underline-offset-4 hover:underline"
                                    >
                                        {purchaseOrder.purchase_request.number}
                                    </Link>
                                ) : (
                                    <p className="truncate font-mono text-xs font-semibold text-foreground">
                                        Data Terakumulasi
                                    </p>
                                )}
                            </div>
                        </div>

                            <div className="flex items-center gap-3 p-3 sm:p-3.5">
                            <div className="flex size-8 shrink-0 items-center justify-center rounded-lg bg-emerald-500/10 text-emerald-600 dark:text-emerald-400">
                                <Calendar className="size-4" />
                            </div>
                            <div className="min-w-0 flex-1">
                                <p className="text-[11px] font-medium text-muted-foreground">
                                    Tanggal Order
                                </p>
                                <p className="text-xs font-semibold text-foreground">
                                    {formatDate(purchaseOrder.order_date)}
                                </p>
                            </div>
                        </div>

                            <div className="flex items-center gap-3 p-3 sm:p-3.5">
                                <div className="flex size-8 shrink-0 items-center justify-center rounded-lg bg-purple-500/10 text-purple-600 dark:text-purple-400">
                                <Clock className="size-4" />
                            </div>
                                <div className="min-w-0 flex-1">
                                    <p className="text-[11px] font-medium text-muted-foreground">
                                    Target Tiba di Toko
                                </p>
                                    <RecordDateInput id="expected_date" aria-label="Target Tiba di Toko" value={editForm.data.expected_date} onChange={(value) => editForm.setData("expected_date", value)} disabled={editForm.processing} /><InputError
                                    message={editForm.errors.expected_date}
                                />
                                </div>
                            </div>
                        </CardContent>
                    </Card>

                    {/* Catatan Internal Card */}
                    <Card className="border-border/70 shadow-xs">
                        <CardHeader className="flex flex-row items-center justify-between border-b border-border/50 px-4 py-2.5">
                            <CardTitle className="flex items-center gap-1.5 text-xs font-semibold tracking-wider text-muted-foreground uppercase">
                            <FileText className="size-3.5 text-primary" />
                            Catatan Internal
                        </CardTitle>
                            {canUpdate && !editOpen && (
                                <Button
                                variant="ghost"
                                size="sm"
                                onClick={() => setEditOpen(true)}
                                className="h-6 gap-1 px-2 text-xs text-muted-foreground hover:text-foreground print:hidden"
                            >
                                <Pencil className="size-3" />
                                {purchaseOrder.notes
                                    ? 'Ubah'
                                    : 'Tambah Catatan'}
                            </Button>
                            )}
                        </CardHeader>
                        <CardContent className="p-3.5"><RecordTextarea aria-label="Catatan Internal" form="edit-order" rows={3} className="w-full rounded-md border border-input bg-background px-3 py-2 text-sm" value={editForm.data.notes} onChange={(event) => editForm.setData("notes", event.target.value)} disabled={editForm.processing} /><InputError message={editForm.errors.notes} /></CardContent>
                    </Card>

                    {/* Disclaimer Permintaan Khusus Tertunda (Bank Permintaan) */}
                    {deferredSpecialItems.length > 0 && (
                        <Card className="border-amber-300/80 bg-amber-50/50 dark:border-amber-900/50 dark:bg-amber-950/20 shadow-xs print:hidden">
                        <CardContent className="flex items-start gap-3 p-4">
                            <Clock className="mt-0.5 size-5 shrink-0 text-amber-600 dark:text-amber-400" />
                            <div className="space-y-1.5 text-xs">
                                <p className="font-semibold text-amber-900 dark:text-amber-200">
                                    Catatan: Permintaan Khusus Ditunda (Bank Permintaan)
                                </p>
                                <p className="leading-relaxed text-amber-800 dark:text-amber-300">
                                    PR sumber memiliki {deferredSpecialItems.length} item permintaan khusus yang dialihkan ke Bank Permintaan untuk dianggarkan pada periode berikutnya (tidak menghambat penyelesaian order ini):
                                </p>
                                <div className="flex flex-wrap gap-2 pt-0.5">
                                    {deferredSpecialItems.map((item) => (
                                        <Badge
                                            key={item.id}
                                            variant="outline"
                                            className="border-amber-300 bg-amber-100/60 text-xs text-amber-900 dark:border-amber-800 dark:bg-amber-900/40 dark:text-amber-200"
                                        >
                                            {item.name} ({formatQuantity(item.bank_quantity ?? item.approved_quantity ?? item.requested_quantity)} {item.unit?.symbol ?? ''})
                                        </Badge>
                                    ))}
                                </div>
                            </div>
                        </CardContent>
                    </Card>
                    )}

                    {/* Line Items Card */}
                    <Card className="border-border/70 shadow-xs">
                    <CardHeader className="flex flex-row items-center justify-between border-b border-border/60 px-4 py-3">
                        <CardTitle className="text-sm font-semibold text-foreground">
                            Rincian Item & Penerimaan
                        </CardTitle>
                        <div className="flex items-center gap-2 text-xs font-medium text-muted-foreground">
                            <Badge
                                variant="outline"
                                className="font-mono text-xs"
                            >
                                {totalItemsCount} Item
                            </Badge>
                            <Badge
                                variant="secondary"
                                className="font-mono text-xs"
                            >
                                Dipesan: {formatQuantity(totalQuantityCount)}{' '}
                                Unit
                            </Badge>
                            {totalReceivedQuantityCount > 0 && (
                                <Badge
                                    variant="outline"
                                    className="border-emerald-500/30 bg-emerald-500/10 font-mono text-xs text-emerald-700 dark:text-emerald-400"
                                >
                                    Diterima:{' '}
                                    {formatQuantity(totalReceivedQuantityCount)}{' '}
                                    Unit
                                </Badge>
                            )}
                        </div>
                    </CardHeader>
                    <CardContent className="p-0">
                        <div className="overflow-x-auto">
                            <Table className="w-full text-left text-sm">
                                <TableHeader>
                                    <TableRow className="border-b border-border/60 bg-muted/40 text-[11px] font-semibold tracking-wider text-muted-foreground uppercase">
                                        <TableHead className="w-10 px-3.5 py-2.5 text-center">
                                            #
                                        </TableHead>
                                        <TableHead className="px-3.5 py-2.5">
                                            Barang & Tipe
                                        </TableHead>
                                        <TableHead className="px-3.5 py-2.5 text-right">
                                            Dipesan
                                        </TableHead>
                                        <TableHead className="px-3.5 py-2.5 text-right">
                                            Diterima (Receipt)
                                        </TableHead>
                                        <TableHead className="w-28 px-3.5 py-2.5 text-center">
                                            Status
                                        </TableHead>
                                    </TableRow>
                                </TableHeader>
                                <TableBody className="divide-y divide-border/50">
                                    {purchaseOrder.items.map((item, index) => {
                                        const itemName =
                                            item.item_type === 'STOCK'
                                                 ? item.item?.name
                                                : item.name;

                                        const itemReceived = (
                                            purchaseOrder.receipts ?? []
                                        ).reduce((sum, receipt) => {
                                            const itemSum = (
                                                receipt.items ?? []
                                            )
                                                .filter(
                                                    (ri) =>
                                                        ri.purchase_order_item_id ===
                                                        item.id,
                                                )
                                                .reduce(
                                                    (s, ri) =>
                                                        s +
                                                        Number(
                                                            ri.received_quantity ||
                                                                0,
                                                        ),
                                                    0,
                                                );
                                            return sum + itemSum;
                                        }, 0);

                                        const isFullyReceived =
                                            itemReceived >=
                                            Number(item.quantity);
                                        const isPartiallyReceived =
                                            itemReceived > 0 &&
                                            !isFullyReceived;

                                        return (
                                            <TableRow
                                                key={item.id}
                                                className="transition-colors hover:bg-muted/20"
                                            >
                                                <TableCell className="px-3.5 py-2.5 text-center font-mono text-xs text-muted-foreground">
                                                    {index + 1}
                                                </TableCell>
                                                <TableCell className="px-3.5 py-2.5">
                                                    <div className="flex flex-wrap items-center gap-2">
                                                        <span className="text-xs font-medium text-foreground">
                                                            {itemName ??
                                                                'Item Tanpa Nama'}
                                                        </span>
                                                        {item.item_type ===
                                                        'STOCK' ? (
                                                            <Badge
                                                                variant="outline"
                                                                className="border-amber-500/30 bg-amber-500/5 text-[10px] font-medium text-amber-700 dark:text-amber-400"
                                                            >
                                                                Stok Reguler
                                                            </Badge>
                                                        ) : (
                                                            <Badge
                                                                variant="outline"
                                                                className="border-purple-500/30 bg-purple-500/5 text-[10px] font-medium text-purple-700 dark:text-purple-400"
                                                            >
                                                                Permintaan
                                                                Khusus
                                                            </Badge>
                                                        )}
                                                    </div>
                                                </TableCell>
                                                <TableCell className="px-3.5 py-2.5 text-right">
                                                    <span className="font-mono text-xs font-semibold text-foreground">
                                                        {formatQuantity(
                                                            item.quantity,
                                                        )}{' '}
                                                    </span>
                                                    <span className="text-[11px] text-muted-foreground">
                                                        {item.unit.symbol}
                                                    </span>
                                                </TableCell>
                                                <TableCell className="px-3.5 py-2.5 text-right">
                                                    <span
                                                        className={`font-mono text-xs font-semibold ${
                                                            itemReceived > 0
                                                                ? 'text-emerald-600 dark:text-emerald-400'
                                                                : 'text-muted-foreground'
                                                        }`}
                                                    >
                                                        {formatQuantity(
                                                            itemReceived,
                                                        )}{' '}
                                                    </span>
                                                    <span className="text-[11px] text-muted-foreground">
                                                        {item.unit.symbol}
                                                    </span>
                                                </TableCell>
                                                <TableCell className="px-3.5 py-2.5 text-center">
                                                    {isFullyReceived ? (
                                                        <Badge
                                                            variant="outline"
                                                            className="border-emerald-500/30 bg-emerald-500/10 text-[10px] font-medium text-emerald-700 dark:text-emerald-300"
                                                        >
                                                            Lengkap
                                                        </Badge>
                                                    ) : isPartiallyReceived ? (
                                                        <Badge
                                                            variant="outline"
                                                            className="border-amber-500/30 bg-amber-500/10 text-[10px] font-medium text-amber-700 dark:text-amber-300"
                                                        >
                                                            Sebagian
                                                        </Badge>
                                                    ) : (
                                                        <Badge
                                                            variant="outline"
                                                            className="border-border/70 text-[10px] font-normal text-muted-foreground"
                                                        >
                                                            Belum Diterima
                                                        </Badge>
                                                    )}
                                                </TableCell>
                                            </TableRow>
                                        );
                                    })}
                                </TableBody>
                                <TableFooter>
                                    <TableRow className="border-t-2 border-border/80 bg-muted/30 font-medium">
                                        <TableCell
                                            colSpan={2}
                                            className="px-3.5 py-2.5 text-right text-xs tracking-wider text-muted-foreground uppercase"
                                        >
                                            Total:
                                        </TableCell>
                                        <TableCell className="px-3.5 py-2.5 text-right">
                                            <span className="font-mono text-sm font-bold text-foreground">
                                                {formatQuantity(
                                                    totalQuantityCount,
                                                )}
                                            </span>
                                            <span className="ml-1 text-[11px] text-muted-foreground">
                                                Unit
                                            </span>
                                        </TableCell>
                                        <TableCell className="px-3.5 py-2.5 text-right">
                                            <span className="font-mono text-sm font-bold text-emerald-600 dark:text-emerald-400">
                                                {formatQuantity(
                                                    totalReceivedQuantityCount,
                                                )}
                                            </span>
                                            <span className="ml-1 text-[11px] text-muted-foreground">
                                                Unit
                                            </span>
                                        </TableCell>
                                        <TableCell></TableCell>
                                    </TableRow>
                                </TableFooter>
                            </Table>
                        </div>
                    </CardContent>
                </Card>

                    <TimelineCard events={timeline} />

                    {/* Drawer: Edit Catatan & Target Kedatangan */}


                    {/* Modal: Konfirmasi Kirim Order ke Toko */}
                    <ConfirmationModal busy={placeForm.processing} open={placeOpen} onOpenChange={setPlaceOpen}>
                    <ConfirmationContent>
                        <ConfirmationHeader>
                            <ConfirmationTitle className="flex items-center gap-2 font-serif text-base font-bold text-foreground">
                                <Truck className="size-5 text-primary" />
                                Kirim Order ke Toko?
                            </ConfirmationTitle>
                        </ConfirmationHeader>



                        <form onSubmit={handlePlaceSubmit} className="flex min-h-0 flex-1 flex-col"><ConfirmationBody>{Object.entries(placeForm.errors).map(([key, message]) => <InputError key={key} message={String(message)} />)}<div className="space-y-1 rounded-lg border border-border/70 bg-muted/40 p-3 text-xs text-muted-foreground">
                            <p>
                                Order{' '}
                                <strong className="text-foreground">
                                    {purchaseOrder.number}
                                </strong>{' '}
                                akan dikirim ke cabang{' '}
                                <strong className="text-foreground">
                                    {targetStore?.name ?? 'Toko'}
                                </strong>{' '}
                                ({totalItemsCount} item,{' '}
                                {formatQuantity(totalQuantityCount)} unit).
                            </p>
                        </div>
                            </ConfirmationBody><ConfirmationFooter className="gap-2 sm:gap-2">
                                <Button
                                    type="button"
                                    variant="outline"
                                    size="sm"
                                    onClick={() => setPlaceOpen(false)}
                                >Tutup</Button>
                                <Button
                                    type="submit"
                                    size="sm"
                                    disabled={placeForm.processing}
                                    className="shadow-xs"
                                >
                                    <CheckCircle2 className="mr-1.5 size-4" />
                                    Ya, Kirim Sekarang
                                </Button>
                            </ConfirmationFooter>
                        </form>
                    </ConfirmationContent>
                </ConfirmationModal>

                    {/* Modal: Konfirmasi Batalkan Order */}
                    <ConfirmationModal busy={cancelForm.processing} open={cancelOpen} onOpenChange={setCancelOpen}>
                    <ConfirmationContent>
                        <ConfirmationHeader>
                            <ConfirmationTitle className="flex items-center gap-2 font-serif text-base font-bold text-destructive">
                                <Ban className="size-5" />
                                Batalkan Order Internal?
                            </ConfirmationTitle>
                        </ConfirmationHeader>

                        <form onSubmit={handleCancelSubmit} className="flex min-h-0 flex-1 flex-col"><ConfirmationBody><p className="text-sm">Order {purchaseOrder.number} akan dibatalkan. Cadangan stok untuk order ini akan dibebaskan.</p>
                            {Object.entries(cancelForm.errors).map(([key, message]) => <InputError key={key} message={String(message)} />)}
                            </ConfirmationBody><ConfirmationFooter className="gap-2 sm:gap-2">
                                <Button
                                    type="button"
                                    variant="outline"
                                    size="sm"
                                    onClick={() => setCancelOpen(false)}
                                >Tutup</Button>
                                <Button
                                    type="submit"
                                    variant="destructive"
                                    size="sm"
                                    disabled={cancelForm.processing}
                                >
                                    Ya, Batalkan Order
                                </Button>
                            </ConfirmationFooter>
                        </form>
                    </ConfirmationContent>
                </ConfirmationModal>
                </PageDrawer>
            </RecordView>
        </>
    );
}

OrderShow.layout = {
    breadcrumbs: [
        { title: 'Portal Pusat', href: '/central/dashboard' },
        { title: 'Order Internal', href: '/central/orders' },
        { title: 'Detail Order', href: '#' },
    ],
};
