import { DateRangePicker } from '@/components/ui/date-range-picker';
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from '@/components/ui/table';
import { router } from '@inertiajs/react';
import { DataTableRow } from '@/components/common/data-table-row';
import { Form, Head, Link } from '@inertiajs/react';
import { ClipboardList, Eye, MoreHorizontal, Search } from 'lucide-react';
import { PageHeader } from '@/components/common/page-header';
import {
    PaginationLinks,
    type PaginationLink,
} from '@/components/common/pagination-links';
import { RequestStatusBadge } from '@/components/common/request-status-badge';
import { EmptyState } from '@/components/common/empty-state';
import { Button } from '@/components/ui/button';
import { Card, CardContent } from '@/components/ui/card';
import {
    DropdownMenu,
    DropdownMenuContent,
    DropdownMenuItem,
    DropdownMenuLabel,
    DropdownMenuTrigger,
} from '@/components/ui/dropdown-menu';
import { Input } from '@/components/ui/input';

type RequestItem = {
    id: number;
    number: string;
    created_at: string;
    required_date?: string | null;
    status: string;
    items_count: number;
    store: { id: number; code: string; name: string };
    requester: { id: number; name: string };
};
type Props = {
    requests: {
        data: RequestItem[];
        links: PaginationLink[];
        current_page?: number;
        per_page?: number;
    };
    stores: { id: number; code: string; name: string }[];
    statuses: { value: string; label: string }[];
    statusCounts?: Record<string, number>;
    types: { value: string; label: string }[];
    filters: {
        store_id: string;
        status: string;
        type: string;
        date_from: string;
        date_to: string;
        keyword: string;
    };
};

export default function CentralRequestIndex({
    requests,
    stores,
    statuses,
    statusCounts = {},
    types,
    filters,
}: Props) {
    const activeStatus = filters.status || 'SUBMITTED';

    const hasActiveFilters = Boolean(
        filters.store_id ||
        (activeStatus && activeStatus !== 'SUBMITTED') ||
        filters.type ||
        filters.date_from ||
        filters.date_to ||
        filters.keyword,
    );

    const selectClass =
        'h-8.5 w-full rounded-md border border-input bg-background px-2.5 py-1 text-xs shadow-2xs focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-ring';

    const currentPage = requests.current_page || 1;
    const perPage = requests.per_page || 15;

    const handleTabChange = (status: string) => {
        router.get(
            '/central/requests',
            {
                keyword: filters.keyword || undefined,
                store_id: filters.store_id || undefined,
                status,
                type: filters.type || undefined,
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
            <Head title="Antrean Permintaan Toko Cabang — Tulola Purchasing" />
            <main className="flex flex-1 flex-col gap-5 p-4 md:p-6">
                <PageHeader badge="Pengadaan" title="Permintaan (PR)" />

                {/* Filter Toolbar */}
                <Card className="border border-border/70 bg-card shadow-2xs">
                    <CardContent className="p-3">
                        <Form
                            action="/central/requests"
                            method="get"
                            className="grid gap-2.5 sm:grid-cols-2 md:grid-cols-3 xl:grid-cols-[1.5fr_1fr_1fr_240px_auto]"
                        >
                            <input
                                type="hidden"
                                name="status"
                                value={activeStatus}
                            />
                            <div className="relative">
                                <Search className="absolute top-2.5 left-2.5 size-3.5 text-muted-foreground" />
                                <Input
                                    name="keyword"
                                    defaultValue={filters.keyword}
                                    placeholder="Cari nomor, PIC, item..."
                                    className="h-8.5 pl-8 text-xs"
                                />
                            </div>
                            <div>
                                <select
                                    name="store_id"
                                    defaultValue={filters.store_id}
                                    className={selectClass}
                                    aria-label="Filter toko cabang"
                                >
                                    <option value="">Semua toko cabang</option>
                                    {stores.map((s) => (
                                        <option key={s.id} value={s.id}>
                                            {s.code} — {s.name}
                                        </option>
                                    ))}
                                </select>
                            </div>
                            <div>
                                <select
                                    name="type"
                                    defaultValue={filters.type}
                                    className={selectClass}
                                    aria-label="Filter tipe"
                                >
                                    <option value="">Semua tipe</option>
                                    {types.map((t) => (
                                        <option key={t.value} value={t.value}>
                                            {t.label}
                                        </option>
                                    ))}
                                </select>
                            </div>
                            <DateRangePicker key={`${filters.date_from}:${filters.date_to}`} defaultValue={{ from: filters.date_from ?? '', to: filters.date_to ?? '' }} />
                            <div className="flex items-center gap-2 sm:col-span-2 xl:col-span-1">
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
                                        <Link href="/central/requests">
                                            Reset
                                        </Link>
                                    </Button>
                                )}
                            </div>
                        </Form>
                    </CardContent>
                </Card>

                <Card className="overflow-hidden border border-border/70 shadow-2xs">
                    <div
                        role="tablist"
                        aria-label="Filter status permintaan"
                        className="flex scrollbar-none overflow-x-auto border-b border-border/60 bg-muted/20 px-2 whitespace-nowrap"
                    >
                        {[
                            ...statuses.map((s) => ({
                                value: s.value,
                                label: s.label,
                                count: statusCounts[s.value] ?? 0,
                            })),
                            { value: 'ALL', label: 'Semua', count: statusCounts.ALL ?? 0 },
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

                    {requests.data.length === 0 ? (
                        <div className="p-4">
                            <EmptyState
                                icon={ClipboardList}
                                title="Tidak ada antrean permintaan"
                                description={
                                    hasActiveFilters
                                        ? 'Tidak ada data permintaan yang cocok dengan kriteria filter.'
                                        : 'Belum ada permintaan yang diajukan oleh toko cabang.'
                                }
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
                                            Nomor PR
                                        </TableHead>
                                        <TableHead className="px-3 py-2.5">
                                            Toko Cabang Asal
                                        </TableHead>
                                        <TableHead className="px-3 py-2.5">
                                            Diajukan Oleh
                                        </TableHead>
                                        <TableHead className="px-3 py-2.5 text-center">
                                            Item
                                        </TableHead>
                                        <TableHead className="px-3 py-2.5">
                                            Tanggal Dibuat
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
                                    {requests.data.map((request, idx) => (
                                        <DataTableRow
                                            key={request.id}
                                            className="transition-colors hover:bg-muted/30"
                                         onOpen={() => router.get(`/central/requests/${request.id}`)}>
                                            <TableCell className="px-3 py-2.5 text-center font-mono text-[11px] text-muted-foreground">
                                                {(currentPage - 1) * perPage +
                                                    idx +
                                                    1}
                                            </TableCell>
                                            <TableCell className="px-3 py-2.5">
                                                <Link
                                                    href={`/central/requests/${request.id}`}
                                                    className="font-mono font-bold text-foreground hover:text-primary hover:underline"
                                                >
                                                    {request.number}
                                                </Link>
                                            </TableCell>
                                            <TableCell className="px-3 py-2.5">
                                                <span className="font-semibold text-foreground">
                                                    {request.store.name}
                                                </span>
                                                <span className="ml-1.5 font-mono text-[11px] text-muted-foreground">
                                                    ({request.store.code})
                                                </span>
                                            </TableCell>
                                            <TableCell className="px-3 py-2.5 font-medium text-foreground">
                                                {request.requester.name}
                                            </TableCell>
                                            <TableCell className="px-3 py-2.5 text-center font-mono font-semibold">
                                                {request.items_count}
                                            </TableCell>
                                            <TableCell className="px-3 py-2.5 text-muted-foreground">
                                                {new Date(
                                                    request.created_at,
                                                ).toLocaleDateString('id-ID', {
                                                    day: 'numeric',
                                                    month: 'short',
                                                    year: 'numeric',
                                                })}
                                            </TableCell>
                                            <TableCell className="px-3 py-2.5 text-center">
                                                <RequestStatusBadge
                                                    status={request.status}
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
                                                                href={`/central/requests/${request.id}`}
                                                                className="flex cursor-pointer items-center"
                                                            >
                                                                <Eye className="mr-2 size-3.5" />
                                                                Tinjau & Proses
                                                            </Link>
                                                        </DropdownMenuItem>
                                                    </DropdownMenuContent>
                                                </DropdownMenu>
                                            </TableCell>
                                        </DataTableRow>
                                    ))}
                                </TableBody>
                            </Table>
                        </div>
                        <div className="border-t border-border/40 p-3">
                            <PaginationLinks pagination={requests} />
                        </div>
                        </>
                    )}
                </Card>
            </main>
        </>
    );
}

CentralRequestIndex.layout = {
    breadcrumbs: [
        { title: 'Portal Pusat', href: '/central/dashboard' },
        { title: 'Permintaan (PR)', href: '/central/requests' },
    ],
};
