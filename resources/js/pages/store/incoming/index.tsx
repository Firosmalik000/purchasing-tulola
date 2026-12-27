import { DateRangePicker } from '@/components/ui/date-range-picker';
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from '@/components/ui/table';
import { router } from '@inertiajs/react';
import { DataTableRow } from '@/components/common/data-table-row';
import { Form, Head, Link } from '@inertiajs/react';
import { Eye, MoreHorizontal, PackageCheck, Search } from 'lucide-react';
import { Input } from '@/components/ui/input';
import { EmptyState } from '@/components/common/empty-state';
import { OrderStatusBadge } from '@/components/common/order-status-badge';
import { PageHeader } from '@/components/common/page-header';
import {
    PaginationLinks,
    type PaginationLink,
} from '@/components/common/pagination-links';
import { Badge } from '@/components/ui/badge';
import { Button } from '@/components/ui/button';
import { Card, CardContent } from '@/components/ui/card';
import {
    DropdownMenu,
    DropdownMenuContent,
    DropdownMenuItem,
    DropdownMenuLabel,
    DropdownMenuTrigger,
} from '@/components/ui/dropdown-menu';
import { formatQuantity } from '@/lib/utils';

type IncomingSummary = {
    id: number;
    number: string;
    order_date: string;
    expected_date?: string | null;
    status: string;
    line_count: number;
    ordered_quantity: number;
    received_quantity: number;
    outstanding_quantity: number;
};
type Store = { id: number; code: string; name: string };
type Props = {
    orders: {
        data: IncomingSummary[];
        links: PaginationLink[];
        current_page?: number;
        per_page?: number;
    };
    stores: Store[];
    selectedStoreId: number;
    statuses: { value: string; label: string }[];
    statusCounts?: Record<string, number>;
    filters: {
        status: string;
        keyword?: string;
        date_from?: string;
        date_to?: string;
    };
};

export default function IncomingOrderIndex({
    orders,
    stores,
    selectedStoreId,
    statuses,
    statusCounts = {},
    filters,
}: Props) {
    const activeStatus = filters.status || 'ALL';

    const hasActiveFilters = Boolean(
        (activeStatus && activeStatus !== 'ALL') || filters.keyword || filters.date_from || filters.date_to,
    );

    const selectClass =
        'h-8.5 rounded-md border border-input bg-background px-3 py-1 text-xs shadow-2xs focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-ring';

    const currentPage = orders.current_page || 1;
    const perPage = orders.per_page || 15;

    const handleTabChange = (status: string) => {
        router.get(
            '/store/incoming',
            {
                store_id: selectedStoreId || undefined,
                keyword: filters.keyword || undefined,
                status: status === 'ALL' ? undefined : status,
                date_from: filters.date_from || undefined,
                date_to: filters.date_to || undefined,
            },
            {
                preserveState: true,
                replace: true,
            },
        );
    };

    return (
        <>
            <Head title="Order Toko — Tulola Purchasing" />
            <main className="flex flex-1 flex-col gap-5 p-4 md:p-6">
                <PageHeader badge="Pengadaan" title="Order Toko" />

                {/* Filter Toolbar */}
                <Card className="border border-border/70 shadow-2xs">
                    <CardContent className="p-3">
                        <Form
                            action="/store/incoming"
                            method="get"
                            className="flex flex-wrap items-center gap-2.5"
                        >
                            {activeStatus !== 'ALL' && (
                                <input
                                    type="hidden"
                                    name="status"
                                    value={activeStatus}
                                />
                            )}
                            <div className="relative min-w-[180px] flex-1 sm:max-w-xs">
                                <Search className="absolute top-2.5 left-2.5 size-3.5 text-muted-foreground" />
                                <Input
                                    name="keyword"
                                    defaultValue={filters.keyword ?? ''}
                                    placeholder="Cari nomor order atau PR..."
                                    className="h-8.5 pl-8 text-xs"
                                />
                            </div>
                            {stores.length > 1 && (
                                <select
                                    name="store_id"
                                    defaultValue={selectedStoreId}
                                    className={selectClass}
                                    aria-label="Pilih toko"
                                >
                                    {stores.map((s) => (
                                        <option key={s.id} value={s.id}>
                                            {s.name} ({s.code})
                                        </option>
                                    ))}
                                </select>
                            )}

                            <div className="w-full min-w-0 sm:w-64"><DateRangePicker key={`${filters.date_from}:${filters.date_to}`} defaultValue={{ from: filters.date_from ?? '', to: filters.date_to ?? '' }} /></div>

                            <Button
                                size="sm"
                                className="h-8.5 px-3 text-xs font-medium shadow-xs"
                            >
                                Filter
                            </Button>
                            {hasActiveFilters && (
                                <Button
                                    variant="ghost"
                                    size="sm"
                                    className="h-8.5 text-xs"
                                    asChild
                                >
                                    <Link href="/store/incoming">Reset</Link>
                                </Button>
                            )}
                        </Form>
                    </CardContent>
                </Card>

                <Card className="overflow-hidden border border-border/70 shadow-2xs">
                    <div
                        role="tablist"
                        aria-label="Filter status order"
                        className="flex scrollbar-none overflow-x-auto border-b border-border/60 bg-muted/20 px-2 whitespace-nowrap"
                    >
                        {[
                            { value: 'ALL', label: 'Semua', count: statusCounts.ALL ?? 0 },
                            ...statuses.map((s) => ({
                                value: s.value,
                                label: s.label,
                                count: statusCounts[s.value] ?? 0,
                            })),
                        ].map((tab) => {
                            const isActive = activeStatus === tab.value;

                            return (
                                <button
                                    key={tab.value}
                                    type="button"
                                    role="tab"
                                    aria-selected={isActive}
                                    onClick={() => handleTabChange(tab.value)}
                                    className={`flex items-center gap-1.5 border-b-2 px-4 py-2.5 text-xs font-semibold transition-colors ${
                                        isActive
                                            ? 'border-primary text-primary'
                                            : 'border-transparent text-muted-foreground hover:text-foreground'
                                    }`}
                                >
                                    <span>{tab.label}</span>
                                    <span
                                        className={`rounded-full px-1.5 py-0.5 font-mono text-[10px] leading-none tabular-nums ${
                                            isActive
                                                ? 'bg-primary/10 text-primary'
                                                : 'bg-muted text-muted-foreground'
                                        }`}
                                    >
                                        {tab.count}
                                    </span>
                                </button>
                            );
                        })}
                    </div>

                    {orders.data.length === 0 ? (
                        <div className="p-4">
                            <EmptyState
                                icon={PackageCheck}
                                title="Belum ada order untuk toko cabang ini"
                                description="Order otomatis muncul setelah permintaan disetujui pusat. Status proses, pengiriman, dan penerimaan dapat dipantau dari sini."
                            />
                        </div>
                    ) : (
                        <>
                        <div className="overflow-x-auto">
                            <Table className="w-full border-collapse text-left text-xs">
                                <TableHeader>
                                    <TableRow className="border-b border-border/60 bg-muted/30 font-medium text-muted-foreground">
                                        <TableHead className="w-12 px-3 py-2.5 text-center">
                                            #
                                        </TableHead>
                                        <TableHead className="px-3 py-2.5">
                                            Nomor Order
                                        </TableHead>
                                        <TableHead className="px-3 py-2.5">Sumber</TableHead>
                                        <TableHead className="px-3 py-2.5">
                                            Estimasi Kedatangan
                                        </TableHead>
                                        <TableHead className="px-3 py-2.5 text-center">
                                            Dialokasikan
                                        </TableHead>
                                        <TableHead className="px-3 py-2.5 text-center">
                                            Diterima
                                        </TableHead>
                                        <TableHead className="px-3 py-2.5 text-center">
                                            Sisa (Outstanding)
                                        </TableHead>
                                        <TableHead className="px-3 py-2.5 text-center">
                                            Status
                                        </TableHead>
                                        <TableHead className="w-16 px-3 py-2.5 text-center">
                                            Aksi
                                        </TableHead>
                                    </TableRow>
                                </TableHeader>
                                <TableBody className="divide-y divide-border/40">
                                    {orders.data.map((order, idx) => {
                                        const isComplete =
                                            Number(
                                                order.outstanding_quantity,
                                            ) <= 0;
                                        const canReceive = [
                                            'ORDERED',
                                            'PARTIALLY_RECEIVED',
                                        ].includes(order.status);
                                        return (
                                            <DataTableRow
                                                key={order.id}
                                                className="transition-colors hover:bg-muted/30"
                                             onOpen={() => router.get(`/store/incoming/${order.id}?store_id=${selectedStoreId}`)}>
                                                <TableCell className="px-3 py-2.5 text-center font-mono text-[11px] text-muted-foreground">
                                                    {(currentPage - 1) *
                                                        perPage +
                                                        idx +
                                                        1}
                                                </TableCell>
                                                <TableCell className="px-3 py-2.5">
                                                    <Link
                                                        href={`/store/incoming/${order.id}?store_id=${selectedStoreId}`}
                                                        className="font-mono font-bold text-foreground hover:text-primary hover:underline"
                                                    >
                                                        {order.number}
                                                    </Link>
                                                </TableCell>
                                                <TableCell className="px-3 py-2.5 font-medium text-foreground">
                                                    Purchasing Pusat
                                                </TableCell>
                                                <TableCell className="px-3 py-2.5 text-muted-foreground">
                                                    {order.expected_date
                                                        ? new Date(
                                                              order.expected_date,
                                                          ).toLocaleDateString(
                                                              'id-ID',
                                                              {
                                                                  day: 'numeric',
                                                                  month: 'short',
                                                                  year: 'numeric',
                                                              },
                                                          )
                                                        : '-'}
                                                </TableCell>
                                                <TableCell className="px-3 py-2.5 text-center font-mono font-semibold">
                                                    {formatQuantity(
                                                        order.ordered_quantity,
                                                    )}
                                                </TableCell>
                                                <TableCell className="px-3 py-2.5 text-center font-mono font-bold text-emerald-600 dark:text-emerald-400">
                                                    {formatQuantity(
                                                        order.received_quantity,
                                                    )}
                                                </TableCell>
                                                <TableCell className="px-3 py-2.5 text-center font-mono font-bold">
                                                    {isComplete ? (
                                                        <Badge
                                                            variant="outline"
                                                            className="border-emerald-500/30 text-[10px] text-emerald-600"
                                                        >
                                                            Lengkap
                                                        </Badge>
                                                    ) : (
                                                        <span className="text-amber-600 dark:text-amber-400">
                                                            {formatQuantity(
                                                                order.outstanding_quantity,
                                                            )}
                                                        </span>
                                                    )}
                                                </TableCell>
                                                <TableCell className="px-3 py-2.5 text-center">
                                                    <OrderStatusBadge
                                                        status={order.status}
                                                    />
                                                </TableCell>
                                                <TableCell className="px-3 py-2.5 text-center">
                                                    <DropdownMenu>
                                                        <DropdownMenuTrigger
                                                            asChild
                                                        >
                                                            <Button
                                                                variant="ghost"
                                                                size="icon"
                                                                className="size-7 text-muted-foreground hover:text-foreground"
                                                            >
                                                                <MoreHorizontal className="size-4" />
                                                                <span className="sr-only">
                                                                    Aksi
                                                                </span>
                                                            </Button>
                                                        </DropdownMenuTrigger>
                                                        <DropdownMenuContent
                                                            align="end"
                                                            className="w-36 text-xs"
                                                        >
                                                            <DropdownMenuLabel className="text-[10px] text-muted-foreground">
                                                                Tindakan
                                                            </DropdownMenuLabel>
                                                            <DropdownMenuItem
                                                                asChild
                                                            >
                                                                <Link
                                                                    href={`/store/incoming/${order.id}?store_id=${selectedStoreId}`}
                                                                    className="flex cursor-pointer items-center"
                                                                >
                                                                    {canReceive ? (
                                                                        <PackageCheck className="mr-2 size-3.5" />
                                                                    ) : (
                                                                        <Eye className="mr-2 size-3.5" />
                                                                    )}
                                                                    {canReceive
                                                                        ? 'Terima Barang'
                                                                        : 'Lihat Detail'}
                                                                </Link>
                                                            </DropdownMenuItem>
                                                        </DropdownMenuContent>
                                                    </DropdownMenu>
                                                </TableCell>
                                            </DataTableRow>
                                        );
                                    })}
                                </TableBody>
                            </Table>
                        </div>
                        <div className="border-t border-border/40 p-3">
                            <PaginationLinks pagination={orders} />
                        </div>
                        </>
                    )}
                </Card>
            </main>
        </>
    );
}

IncomingOrderIndex.layout = {
    breadcrumbs: [
        { title: 'Portal Toko', href: '/store/dashboard' },
        { title: 'Order Toko', href: '/store/incoming' },
    ],
};
