import { TimelineCard, type TimelineEvent } from '@/components/common/timeline';
import { useConfirmation } from '@/components/common/confirmation-modal';
import { OrderStatusBadge } from '@/components/common/order-status-badge';
import { PageDrawer } from '@/components/common/page-drawer';
import {
    RequestStatusBadge,
    requestStatusLabel,
} from '@/components/common/request-status-badge';
import {
    getPurchaseRequestSteps,
    WorkflowStepper,
} from '@/components/common/workflow-stepper';
import { Button } from '@/components/ui/button';
import { Card, CardContent, CardHeader, CardTitle } from '@/components/ui/card';
import { formatQuantity } from '@/lib/utils';
import { Form, Head, Link } from '@inertiajs/react';
import {
    ArrowUpRight,
    History as HistoryIcon,
    Pencil,
    Send,
    Truck
} from 'lucide-react';
import RequestForm from './form';

type RequestItem = {
    id: number;
    type: 'STOCK' | 'SPECIAL';
    item: { id: number; sku: string; name: string; } | null;
    name: string | null;
    description: string | null;
    sample_image_url: string | null;
    unit: { id: number; name: string; symbol: string; };
    current_stock_snapshot: number | null;
    standard_stock_snapshot: number | null;
    suggested_quantity: number | null;
    requested_quantity: number;
    approved_quantity: number | null;
    bank_quantity?: number | null;
    required_date: string | null;
    reason: string | null;
    status: string | null;
};
type History = {
    id: number;
    from_status: string | null;
    to_status: string;
    created_at: string;
    changer: { name: string } | null;
};
type PurchaseRequest = {
    id: number;
    number: string;
    status: string;
    required_date: string | null;
    notes: string | null;
    submitted_at: string | null;
    store: { id: number; code: string; name: string };
    purchase_order: {
        id: number;
        number: string;
        status: string;
        expected_date: string | null;
    } | null;
    items: RequestItem[];
    status_histories: History[];
};

export default function RequestShow({
    purchaseRequest,
    timeline = [],
}: {
    purchaseRequest: PurchaseRequest;
    timeline: TimelineEvent[];
}) {
    const confirmAction = useConfirmation();
    const steps = getPurchaseRequestSteps(purchaseRequest.status);
    const order = purchaseRequest.purchase_order;
    const orderCanBeReceived = ['ORDERED', 'PARTIALLY_RECEIVED'].includes(
        order?.status ?? '',
    );

    return (
        <>
            <Head title={`Permintaan ${purchaseRequest.number}`} />
            <PageDrawer title={purchaseRequest.number} description={<RequestStatusBadge status={purchaseRequest.status} />} returnUrl={'/store/requests'} footer={<><div className="flex flex-wrap items-center gap-2.5">

                {purchaseRequest.status === 'DRAFT' && (
                    <>
                        <Button
                                        variant="outline"
                                        className="gap-1.5"
                                        asChild
                                    >
                                        <Link
                                            href={`/store/requests/${purchaseRequest.id}/edit`}
                                        >
                                            <Pencil className="size-3.5" /> Edit
                                        </Link>
                                    </Button>
                        <Form
                                        onBefore={() => { confirmAction({ title: 'Ajukan Permintaan', description: `Ajukan permintaan ${purchaseRequest.number} ke kantor pusat?`, url: `/store/requests/${purchaseRequest.id}/submit`, method: 'post', confirmLabel: 'Ajukan' }); return false; }}
                                        action={`/store/requests/${purchaseRequest.id}/submit`}
                                        method="post"
                                    >
                                        {({ processing }) => (
                                            <Button
                                                disabled={
                                                    processing ||
                                                    purchaseRequest.items
                                                        .length === 0
                                                }
                                                className="gap-1.5 bg-amber-600 font-medium text-white hover:bg-amber-700 dark:bg-amber-500 dark:hover:bg-amber-600"
                                            >
                                                <Send className="size-3.5" />{' '}
                                                Ajukan
                                            </Button>
                                        )}
                                    </Form>
                    </>
                )}

            </div></>}>


                {/* Workflow Stepper */}
                <Card className="border-border/70 shadow-xs">
                    <CardHeader className="border-b border-border/50 pb-4">
                        <CardTitle className="text-sm font-semibold tracking-wider text-muted-foreground uppercase">
                            Alur Proses Pengadaan
                        </CardTitle>
                    </CardHeader>
                    <CardContent className="pt-6">
                        <WorkflowStepper
                            steps={steps}
                            completionLabel="Disetujui"
                        />
                    </CardContent>
                </Card>

                {order && (
                    <Card className="border-border/70 shadow-xs">
                        <CardContent className="flex flex-col gap-3 p-3.5 sm:flex-row sm:items-center sm:justify-between">
                            <div className="flex min-w-0 items-start gap-3">
                                <div className="flex size-10 shrink-0 items-center justify-center rounded-xl bg-blue-500/10 text-blue-700 dark:text-blue-300">
                                    <Truck className="size-5" />
                                </div>
                                <div className="min-w-0 space-y-1.5">
                                    <div className="flex flex-wrap items-center gap-2">
                                        <p className="font-mono text-sm font-bold text-foreground">
                                            {order.number}
                                        </p>
                                        <OrderStatusBadge
                                            status={order.status}
                                        />
                                    </div>
                                    <p className="max-w-2xl text-xs leading-relaxed text-muted-foreground">
                                        {order.status === 'DRAFT'
                                            ? 'Permintaan sudah menjadi order dan sedang diproses purchasing pusat.'
                                            : orderCanBeReceived
                                              ? 'Order sudah dikirim. Konfirmasikan jumlah barang setelah diterima dan diperiksa.'
                                              : order.status === 'COMPLETED'
                                                ? 'Seluruh barang pada order ini sudah diterima.'
                                                : 'Order dibatalkan oleh purchasing pusat.'}
                                    </p>
                                    {order.expected_date && (
                                        <p className="text-xs font-medium text-foreground">
                                            Estimasi tiba:{' '}
                                            {new Date(
                                                order.expected_date,
                                            ).toLocaleDateString('id-ID', {
                                                day: 'numeric',
                                                month: 'long',
                                                year: 'numeric',
                                            })}
                                        </p>
                                    )}
                                </div>
                            </div>
                            <Button
                                variant={
                                    orderCanBeReceived ? 'default' : 'outline'
                                }
                                className="shrink-0 gap-1.5"
                                asChild
                            >
                                <Link
                                    href={`/store/incoming/${order.id}?store_id=${purchaseRequest.store.id}`}
                                >
                                    {orderCanBeReceived
                                        ? 'Terima Barang'
                                        : 'Lihat Order'}
                                    <ArrowUpRight className="size-3.5" />
                                </Link>
                            </Button>
                        </CardContent>
                    </Card>
                )}

                {/* Document Information Meta */}
                <RequestForm embedded readOnly
                    stores={[purchaseRequest.store]} selectedStoreId={purchaseRequest.store.id}
                    items={purchaseRequest.items.flatMap((line) => line.item ? [{ ...line.item, unit: line.unit }] : [])}
                    units={purchaseRequest.items.map((line) => line.unit)}
                    purchaseRequest={{ ...purchaseRequest, store_id: purchaseRequest.store.id, items: purchaseRequest.items.map((line) => ({ ...line, item_id: line.item?.id ?? null, unit_id: line.unit.id })) }}
                />
                <Card><CardHeader><CardTitle className="text-sm">Hasil Pemeriksaan Pusat</CardTitle></CardHeader><CardContent className="space-y-3">{purchaseRequest.items.map((line) => <div key={line.id} className="flex flex-wrap items-center justify-between gap-2 border-b border-border pb-3 text-sm"><span>{line.item?.name ?? line.name}</span><span>Disetujui: {line.approved_quantity == null ? 'Menunggu review' : formatQuantity(line.approved_quantity)} · Bank: {formatQuantity(line.bank_quantity ?? 0)} {line.unit.symbol}</span></div>)}</CardContent></Card>

                <TimelineCard events={timeline} />
            </PageDrawer>
        </>
    );
}

RequestShow.layout = {
    breadcrumbs: [
        { title: 'Portal Toko', href: '/store/dashboard' },
        { title: 'Permintaan (PR)', href: '/store/requests' },
        { title: 'Detail Permintaan', href: '#' },
    ],
};
