import { DateRangePicker } from '@/components/ui/date-range-picker';
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from '@/components/ui/table';
import { DataTableRow } from '@/components/common/data-table-row';
import { Drawer, DrawerBody, DrawerContent, DrawerDescription, DrawerFooter, DrawerHeader, DrawerTitle } from '@/components/common/drawer';
import { PageHeader } from '@/components/common/page-header';
import {
    PaginationLinks,
    type PaginationLink,
} from '@/components/common/pagination-links';
import { CatalogItemSelect } from '@/components/store/catalog-item-select';
import { Button } from '@/components/ui/button';
import { Card, CardContent } from '@/components/ui/card';
import {
    DropdownMenu,
    DropdownMenuContent,
    DropdownMenuItem,
    DropdownMenuLabel,
    DropdownMenuSeparator,
    DropdownMenuTrigger,
} from '@/components/ui/dropdown-menu';
import { Input } from '@/components/ui/input';
import { Label } from '@/components/ui/label';
import { formatQuantity } from '@/lib/utils';
import { Form, Head, router } from '@inertiajs/react';
import {
    AlertCircle,
    ArrowDownRight,
    ArrowUpRight,
    Calendar,
    CheckCircle2,
    Clock,
    Download,
    Eye,
    FileDown,
    FileSpreadsheet,
    FileText,
    History,
    MoreHorizontal,
    Plus,
    PlusCircle,
    Printer,
    RotateCcw,
    Search,
    Trash2,
    Warehouse,
} from 'lucide-react';
import { useState } from 'react';

type Store = { id: number; code: string; name: string };
type Item = {
    id: number;
    sku: string;
    name: string;
    category?: { id: number; name: string } | null;
    is_active?: boolean;
    cost_price?: string | null;
    min_stock?: string | null;
    target_stock?: string | null;
    unit: { symbol: string };
    stocks: {
        quantity: string;
        average_unit_cost: string;
        total_value: string;
    }[];
    stock_standards: {
        standard_quantity: string;
        min_quantity?: string | null;
    }[];
};
type SimpleItem = {
    id: number;
    sku: string;
    name: string;
    cost_price?: string | null;
    min_stock?: string | null;
    target_stock?: string | null;
    unit: { symbol: string };
};
type MovementItem = {
    id: number;
    item_id: number;
    sku: string;
    name: string;
    unit: string;
    previous_quantity: number;
    new_quantity: number;
    quantity_difference: number;
    unit_cost: number | null;
};
type Movement = {
    id: number;
    batch_id?: number | null;
    batch_number?: string;
    reference_type?: string | null;
    reference_id?: number | null;
    store_id?: number;
    movement_type: string;
    reason: string;
    notes?: string | null;
    created_at: string;
    total_items?: number;
    quantity_difference: number | string;
    previous_quantity?: number | string | null;
    new_quantity?: number | string | null;
    unit_cost?: number | string | null;
    movement_value?: number | string | null;
    new_value?: number | string | null;
    item: {
        id?: number | null;
        sku: string;
        name: string;
        unit?: string | null;
    };
    items?: MovementItem[];
    creator: { id?: number; name: string } | null;
    supplier: { id?: number; code?: string; name: string } | null;
};
type Props = {
    stores?: Store[];
    centralStore?: { id: number; code: string; name: string } | null;
    selectedStoreId: number | null;
    items: {
        data: Item[];
        links: PaginationLink[];
        current_page?: number;
        per_page?: number;
        total?: number;
    };
    categories?: { id: number; name: string }[];
    allItems?: SimpleItem[];
    movements: {
        data: Movement[];
        links: PaginationLink[];
        current_page?: number;
        per_page?: number;
        total?: number;
    };
    suppliers?: { id: number; code: string; name: string }[];
    movementTypes: { value: string; label: string }[];
    filters: {
        search: string;
        tab?: string;
        category_id?: string;
        status?: string;
        movement_type?: string;
        date_from?: string;
        date_to?: string;
    };
};

type BulkRow = {
    item_id: number;
    quantity: number;
};

export default function InventoryIndex({
    stores = [],
    centralStore,
    selectedStoreId,
    items,
    categories = [],
    allItems = [],
    movements,
    suppliers = [],
    movementTypes,
    filters,
}: Props) {
    const activeStore = centralStore ??
        stores.find((s) => s.id === selectedStoreId) ?? {
            id: selectedStoreId ?? 1,
            code: 'HO-JKT',
            name: 'Head Office Jakarta',
        };
    const currentPage = items.current_page || 1;
    const perPage = items.per_page || 15;
    const activeTab = filters.tab || 'stocks';

    const [stockModalItem, setStockModalItem] = useState<Item | null>(null);
    const [stockMode, setStockMode] = useState<'add' | 'set'>('add');
    const [stockQtyInput, setStockQtyInput] = useState<string>('');
    const [stockSetType, setStockSetType] = useState<string>('CORRECTION');
    const [standardModalItem, setStandardModalItem] = useState<Item | null>(
        null,
    );

    const openStockModal = (item: Item) => {
        setStockMode('add');
        setStockQtyInput('');
        setStockSetType('CORRECTION');
        setStockModalItem(item);
    };

    // Bulk Stock Addition Modal State
    const [bulkModalOpen, setBulkModalOpen] = useState(false);
    const [bulkMovementType, setBulkMovementType] = useState('STOCK_IN');
    const [bulkReason, setBulkReason] = useState(
        'Penerimaan stok dari pusat / supplier',
    );
    const [bulkSupplierId, setBulkSupplierId] = useState<string>('');
    const [bulkNotes, setBulkNotes] = useState('');
    const [bulkRows, setBulkRows] = useState<BulkRow[]>([]);
    const [bulkSubmitting, setBulkSubmitting] = useState(false);
    const [bulkError, setBulkError] = useState<string | null>(null);
    const [bulkOptionsLoaded, setBulkOptionsLoaded] = useState(false);

    // Detail Modal State for Transaction
    const [detailMovement, setDetailMovement] = useState<Movement | null>(null);

    const handleOpenBulkModal = () => {
        setBulkError(null);
        setBulkMovementType('STOCK_IN');
        setBulkReason('Penerimaan stok dari pusat / supplier');
        setBulkSupplierId('');
        setBulkNotes('');

        if (allItems.length > 0) {
            setBulkRows([
                {
                    item_id: allItems[0].id,
                    quantity: 1,
                },
            ]);
        } else {
            setBulkRows([]);
        }
        setBulkModalOpen(true);

        if (!bulkOptionsLoaded) {
            router.reload({
                only: ['allItems', 'suppliers'],
                onSuccess: (page) => {
                    setBulkOptionsLoaded(true);
                    const loadedItems =
                        (page.props.allItems as SimpleItem[] | undefined) ?? [];
                    if (loadedItems.length > 0) {
                        setBulkRows((rows) =>
                            rows.length > 0
                                ? rows
                                : [{ item_id: loadedItems[0].id, quantity: 1 }],
                        );
                    }
                },
            });
        }
    };

    const handleAddBulkRow = () => {
        if (allItems.length === 0) return;
        const usedIds = new Set(bulkRows.map((r) => r.item_id));
        const available =
            allItems.find((it) => !usedIds.has(it.id)) || allItems[0];

        setBulkRows([
            ...bulkRows,
            {
                item_id: available.id,
                quantity: 1,
            },
        ]);
    };

    const handleRemoveBulkRow = (index: number) => {
        setBulkRows(bulkRows.filter((_, i) => i !== index));
    };

    const handleBulkItemChange = (index: number, itemId: number) => {
        setBulkRows(
            bulkRows.map((row, i) =>
                i === index
                    ? {
                          ...row,
                          item_id: itemId,
                      }
                    : row,
            ),
        );
    };

    const handleBulkQtyChange = (index: number, qty: number) => {
        setBulkRows(
            bulkRows.map((row, i) =>
                i === index ? { ...row, quantity: Math.max(1, qty) } : row,
            ),
        );
    };

    const handleBulkSubmit = (e: React.FormEvent) => {
        e.preventDefault();
        if (!selectedStoreId) {
            setBulkError('Silakan pilih toko cabang terlebih dahulu.');
            return;
        }
        if (bulkRows.length === 0) {
            setBulkError('Minimal tambahkan 1 item barang.');
            return;
        }
        if (!bulkReason.trim()) {
            setBulkError('Alasan penambahan stok wajib diisi.');
            return;
        }

        setBulkSubmitting(true);
        setBulkError(null);

        router.post(
            '/central/inventory/bulk-stock',
            {
                store_id: selectedStoreId,
                movement_type: bulkMovementType,
                reason: bulkReason,
                supplier_id: bulkSupplierId ? Number(bulkSupplierId) : null,
                notes: bulkNotes || null,
                items: bulkRows,
            },
            {
                preserveScroll: true,
                onSuccess: () => {
                    setBulkModalOpen(false);
                    setBulkRows([]);
                },
                onError: (errors) => {
                    const firstMsg = Object.values(errors)[0] as string;
                    setBulkError(
                        firstMsg || 'Gagal menambahkan stok kolektif.',
                    );
                },
                onFinish: () => {
                    setBulkSubmitting(false);
                },
            },
        );
    };

    const totalBulkQuantity = bulkRows.reduce(
        (sum, r) => sum + (Number(r.quantity) || 0),
        0,
    );

    const getMovementTypeBadge = (type: string) => {
        switch (type) {
            case 'STOCK_IN':
                return (
                    <span className="inline-flex items-center gap-1 rounded-full bg-emerald-500/10 px-2 py-0.5 text-[10px] font-semibold text-emerald-600 dark:text-emerald-400">
                        <ArrowUpRight className="size-3" />
                        Tambah Stok
                    </span>
                );
            case 'ORDER_RECEIVED':
                return (
                    <span className="inline-flex items-center gap-1 rounded-full bg-sky-500/10 px-2 py-0.5 text-[10px] font-semibold text-sky-600 dark:text-sky-400">
                        <ArrowUpRight className="size-3" />
                        Penerimaan PO
                    </span>
                );
            case 'DISTRIBUTION_OUT':
                return (
                    <span className="inline-flex items-center gap-1 rounded-full bg-rose-500/10 px-2 py-0.5 text-[10px] font-semibold text-rose-600 dark:text-rose-400">
                        <ArrowDownRight className="size-3" />
                        Distribusi Cabang
                    </span>
                );
            case 'DISTRIBUTION_CANCELLED':
                return (
                    <span className="inline-flex items-center gap-1 rounded-full bg-slate-500/10 px-2 py-0.5 text-[10px] font-semibold text-slate-600 dark:text-slate-400">
                        <ArrowUpRight className="size-3" />
                        Batal Distribusi
                    </span>
                );
            case 'CORRECTION':
                return (
                    <span className="inline-flex items-center gap-1 rounded-full bg-amber-500/10 px-2 py-0.5 text-[10px] font-semibold text-amber-600 dark:text-amber-400">
                        <ArrowDownRight className="size-3" />
                        Koreksi
                    </span>
                );
            case 'OPENING_BALANCE':
                return (
                    <span className="inline-flex items-center rounded-full bg-purple-500/10 px-2 py-0.5 text-[10px] font-semibold text-purple-600 dark:text-purple-400">
                        Saldo Awal
                    </span>
                );
            case 'MANUAL_UPDATE':
                return (
                    <span className="inline-flex items-center rounded-full bg-slate-500/10 px-2 py-0.5 text-[10px] font-semibold text-slate-600 dark:text-slate-400">
                        Pembaruan Manual
                    </span>
                );
            default:
                return (
                    <span className="inline-flex items-center rounded-full bg-muted px-2 py-0.5 text-[10px] font-semibold text-muted-foreground">
                        {type}
                    </span>
                );
        }
    };

    const exportParams = new URLSearchParams();
    if (filters.search) exportParams.set('search', filters.search);
    if (filters.category_id) exportParams.set('category_id', filters.category_id);
    if (filters.status) exportParams.set('status', filters.status);
    const exportQuery = exportParams.toString() ? `?${exportParams.toString()}` : '';

    return (
        <>
            <Head title="Manajemen Inventaris Stok & Mutasi" />
            <main className="flex flex-1 flex-col gap-5 p-4 md:p-6">
                <PageHeader
                    badge="Inventaris Pusat"
                    title="Stok & Mutasi Pusat"
                    actions={
                        <div className="flex flex-wrap items-center gap-2">
                            <Button
                                variant="outline"
                                size="sm"
                                className="h-8.5 gap-1.5 text-xs shadow-xs"
                                asChild
                            >
                                <a
                                    href={`/central/inventory/print${exportQuery}`}
                                    target="_blank"
                                    rel="noreferrer"
                                >
                                    <Printer className="size-3.5 text-purple-600 dark:text-purple-400" />
                                    <span>Cetak Lembar</span>
                                </a>
                            </Button>
                            <Button
                                variant="outline"
                                size="sm"
                                className="h-8.5 gap-1.5 text-xs shadow-xs"
                                asChild
                            >
                                <a href={`/central/inventory/pdf${exportQuery}`}>
                                    <FileDown className="size-3.5 text-rose-600 dark:text-rose-400" />
                                    <span>Unduh PDF</span>
                                </a>
                            </Button>
                            <DropdownMenu>
                                <DropdownMenuTrigger asChild>
                                    <Button
                                        variant="outline"
                                        size="sm"
                                        className="h-8.5 gap-1.5 text-xs shadow-xs"
                                    >
                                        <Download className="size-3.5 text-emerald-600 dark:text-emerald-400" />
                                        <span>Export Data</span>
                                    </Button>
                                </DropdownMenuTrigger>
                                <DropdownMenuContent align="end" className="w-56">
                                    <DropdownMenuLabel className="text-[11px] font-normal text-muted-foreground">
                                        Laporan Stok Terbaru ({activeStore?.code ?? 'HO-JKT'})
                                    </DropdownMenuLabel>
                                    <DropdownMenuItem asChild>
                                        <a
                                            href={`/central/inventory/excel${exportQuery}`}
                                            className="flex cursor-pointer items-center gap-2"
                                        >
                                            <FileSpreadsheet className="size-4 text-emerald-600" />
                                            <div className="flex flex-col">
                                                <span className="font-medium">Export Excel (.xlsx)</span>
                                                <span className="text-[10px] text-muted-foreground">Format resmi dengan styling & formula</span>
                                            </div>
                                        </a>
                                    </DropdownMenuItem>
                                    <DropdownMenuItem asChild>
                                        <a
                                            href={`/central/inventory/csv${exportQuery}`}
                                            className="flex cursor-pointer items-center gap-2"
                                        >
                                            <FileText className="size-4 text-sky-600" />
                                            <div className="flex flex-col">
                                                <span className="font-medium">Export CSV (.csv)</span>
                                                <span className="text-[10px] text-muted-foreground">Standar UTF-8 BOM untuk spreadsheet</span>
                                            </div>
                                        </a>
                                    </DropdownMenuItem>
                                </DropdownMenuContent>
                            </DropdownMenu>
                            <Button
                                size="sm"
                                className="h-8.5 text-xs shadow-xs"
                                onClick={handleOpenBulkModal}
                            >
                                <PlusCircle className="mr-1.5 size-3.5" />
                                Tambah Stok Kolektif
                            </Button>
                        </div>
                    }
                />

                {/* Filter Card (terpisah dari card datatable) */}
                <Card className="border-border/70 shadow-xs">
                    <CardContent className="p-3.5">
                        {activeTab === 'stocks' ? (
                            <Form
                                action="/central/inventory"
                                method="get"
                                className="flex flex-wrap items-center gap-2"
                            >
                                <input type="hidden" name="tab" value="stocks" />
                                <div className="relative min-w-[200px] flex-1 sm:max-w-xs">
                                    <Search className="pointer-events-none absolute top-1/2 left-2.5 size-3.5 -translate-y-1/2 text-muted-foreground" />
                                    <Input
                                        name="search"
                                        defaultValue={filters.search}
                                        placeholder="Cari SKU atau nama barang..."
                                        className="h-8.5 w-full pl-8 text-xs"
                                    />
                                </div>

                                <select
                                    name="category_id"
                                    defaultValue={filters.category_id ?? ''}
                                    className="h-8.5 w-auto rounded-md border border-input bg-background px-2.5 py-1 text-xs shadow-2xs focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-ring"
                                    aria-label="Filter kategori"
                                >
                                    <option value="">Semua Kategori</option>
                                    {categories.map((c) => (
                                        <option key={c.id} value={c.id}>
                                            {c.name}
                                        </option>
                                    ))}
                                </select>

                                <select
                                    name="status"
                                    defaultValue={filters.status ?? ''}
                                    className="h-8.5 w-auto rounded-md border border-input bg-background px-2.5 py-1 text-xs shadow-2xs focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-ring"
                                    aria-label="Filter status"
                                >
                                    <option value="">Semua Status</option>
                                    <optgroup label="Status Stok">
                                        <option value="aman">Stok Aman</option>
                                        <option value="restock">Perlu Restock</option>
                                        <option value="kritis">Stok Kritis (≤ Min)</option>
                                        <option value="habis">Stok Habis (0)</option>
                                    </optgroup>
                                    <optgroup label="Status Master Item">
                                        <option value="active">Item Aktif</option>
                                        <option value="inactive">Item Nonaktif</option>
                                    </optgroup>
                                </select>

                                <Button
                                    size="sm"
                                    type="submit"
                                    className="h-8.5 shrink-0 px-3 text-xs font-medium shadow-xs"
                                >
                                    Filter
                                </Button>

                                {(filters.search || filters.category_id || filters.status) && (
                                    <Button
                                        variant="ghost"
                                        size="sm"
                                        className="h-8.5 shrink-0 px-2 text-xs text-muted-foreground hover:text-foreground"
                                        asChild
                                    >
                                        <a href="/central/inventory?tab=stocks">
                                            <RotateCcw className="mr-1 size-3" />
                                            Reset
                                        </a>
                                    </Button>
                                )}
                            </Form>
                        ) : (
                            <form
                                onSubmit={(e) => {
                                    e.preventDefault();
                                    const form = e.currentTarget;
                                    const searchVal = (
                                        form.elements.namedItem('search') as HTMLInputElement
                                    )?.value;
                                    const dateFromVal = (
                                        form.elements.namedItem('date_from') as HTMLInputElement
                                    )?.value;
                                    const dateToVal = (
                                        form.elements.namedItem('date_to') as HTMLInputElement
                                    )?.value;
                                    const moveTypeVal = (
                                        form.elements.namedItem('movement_type') as HTMLSelectElement
                                    )?.value;
                                    router.get(
                                        '/central/inventory',
                                        {
                                            tab: 'history',
                                            search: searchVal || undefined,
                                            movement_type: moveTypeVal || undefined,
                                            date_from: dateFromVal || undefined,
                                            date_to: dateToVal || undefined,
                                        },
                                        {
                                            only: ['items', 'movements', 'filters'],
                                            preserveState: true,
                                            replace: true,
                                        },
                                    );
                                }}
                                className="flex flex-wrap items-center gap-2"
                            >
                                <div className="relative min-w-[180px] flex-1 sm:max-w-xs">
                                    <Search className="pointer-events-none absolute top-1/2 left-2.5 size-3.5 -translate-y-1/2 text-muted-foreground" />
                                    <Input
                                        name="search"
                                        defaultValue={filters.search}
                                        placeholder="Cari SKU atau nama barang..."
                                        className="h-8.5 w-full pl-8 text-xs"
                                    />
                                </div>

                                <div className="w-full shrink-0 sm:w-60">
                                    <DateRangePicker
                                        key={`${filters.date_from}:${filters.date_to}`}
                                        defaultValue={{
                                            from: filters.date_from ?? '',
                                            to: filters.date_to ?? '',
                                        }}
                                    />
                                </div>

                                <select
                                    name="movement_type"
                                    defaultValue={filters.movement_type || ''}
                                    className="h-8.5 w-auto rounded-md border border-input bg-background px-2.5 py-1 text-xs shadow-2xs focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-ring"
                                    aria-label="Filter tipe mutasi"
                                >
                                    <option value="">Semua Tipe Mutasi</option>
                                    {movementTypes.map((mt) => (
                                        <option key={mt.value} value={mt.value}>
                                            {mt.label}
                                        </option>
                                    ))}
                                </select>

                                <Button
                                    type="submit"
                                    size="sm"
                                    className="h-8.5 shrink-0 px-3 text-xs font-medium shadow-xs"
                                >
                                    Filter
                                </Button>

                                {(filters.search || filters.movement_type) && (
                                    <Button
                                        type="button"
                                        variant="ghost"
                                        size="sm"
                                        onClick={() => {
                                            router.get(
                                                '/central/inventory',
                                                { tab: 'history' },
                                                {
                                                    only: ['items', 'movements', 'filters'],
                                                    preserveState: true,
                                                    replace: true,
                                                },
                                            );
                                        }}
                                        className="h-8.5 shrink-0 px-2 text-xs text-muted-foreground hover:text-foreground"
                                    >
                                        <RotateCcw className="mr-1 size-3" />
                                        Reset
                                    </Button>
                                )}
                            </form>
                        )}
                    </CardContent>
                </Card>

                {/* DataTable Card: Tabs + Table + Pagination */}
                <Card className="overflow-hidden border-border/70 shadow-xs">
                    {/* Header: Tabs left, Store badge & Export right */}
                    <div className="flex flex-col gap-2 border-b border-border/60 px-4 pt-2 sm:flex-row sm:items-center sm:justify-between">
                        <div className="flex scrollbar-none overflow-x-auto whitespace-nowrap">
                            <button
                                type="button"
                                onClick={() =>
                                    router.get(
                                        '/central/inventory',
                                        {
                                            tab: 'stocks',
                                            search: filters.search || undefined,
                                            category_id: filters.category_id || undefined,
                                            status: filters.status || undefined,
                                        },
                                        {
                                            only: ['items', 'movements', 'filters'],
                                            preserveState: true,
                                            replace: true,
                                        },
                                    )
                                }
                                className={`flex items-center gap-2 border-b-2 px-3 py-2.5 text-xs font-semibold transition-colors ${
                                    activeTab === 'stocks'
                                        ? 'border-primary text-primary'
                                        : 'border-transparent text-muted-foreground hover:text-foreground'
                                }`}
                            >
                                <Warehouse className="size-3.5" />
                                Stok Barang ({items.total ?? items.data.length})
                            </button>
                            <button
                                type="button"
                                onClick={() =>
                                    router.get(
                                        '/central/inventory',
                                        {
                                            tab: 'history',
                                            search: filters.search || undefined,
                                            category_id: filters.category_id || undefined,
                                            status: filters.status || undefined,
                                            movement_type: filters.movement_type || undefined,
                                            date_from: filters.date_from || undefined,
                                            date_to: filters.date_to || undefined,
                                        },
                                        {
                                            only: ['items', 'movements', 'filters'],
                                            preserveState: true,
                                            replace: true,
                                        },
                                    )
                                }
                                className={`flex items-center gap-2 border-b-2 px-3 py-2.5 text-xs font-semibold transition-colors ${
                                    activeTab === 'history'
                                        ? 'border-primary text-primary'
                                        : 'border-transparent text-muted-foreground hover:text-foreground'
                                }`}
                            >
                                <History className="size-3.5" />
                                Riwayat Mutasi ({movements.total ?? movements.data.length})
                            </button>
                        </div>

                        <div className="flex flex-wrap items-center gap-2 pb-2 sm:pb-0">
                            <span className="inline-flex items-center gap-1.5 rounded-md bg-muted px-2 py-1 text-[11px] font-medium text-muted-foreground">
                                <Warehouse className="size-3 text-primary" />
                                {activeStore?.code ?? 'HO-JKT'}
                            </span>
                            {activeTab === 'stocks' && (
                                <div className="flex items-center gap-0.5 text-xs">
                                    <Button
                                        variant="ghost"
                                        size="sm"
                                        className="h-7 px-2 text-xs text-muted-foreground hover:text-foreground"
                                        asChild
                                    >
                                        <a
                                            href={`/central/inventory/print${exportQuery}`}
                                            target="_blank"
                                            rel="noreferrer"
                                            title="Cetak Lembar Laporan"
                                        >
                                            <Printer className="mr-1 size-3 text-purple-600 dark:text-purple-400" />
                                            Cetak
                                        </a>
                                    </Button>
                                    <Button
                                        variant="ghost"
                                        size="sm"
                                        className="h-7 px-2 text-xs text-muted-foreground hover:text-foreground"
                                        asChild
                                    >
                                        <a
                                            href={`/central/inventory/pdf${exportQuery}`}
                                            title="Unduh Dokumen PDF"
                                        >
                                            <FileDown className="mr-1 size-3 text-rose-600 dark:text-rose-400" />
                                            PDF
                                        </a>
                                    </Button>
                                    <Button
                                        variant="ghost"
                                        size="sm"
                                        className="h-7 px-2 text-xs text-muted-foreground hover:text-foreground"
                                        asChild
                                    >
                                        <a
                                            href={`/central/inventory/excel${exportQuery}`}
                                            title="Export Excel .xlsx"
                                        >
                                            <FileSpreadsheet className="mr-1 size-3 text-emerald-600 dark:text-emerald-400" />
                                            Excel
                                        </a>
                                    </Button>
                                    <Button
                                        variant="ghost"
                                        size="sm"
                                        className="h-7 px-2 text-xs text-muted-foreground hover:text-foreground"
                                        asChild
                                    >
                                        <a
                                            href={`/central/inventory/csv${exportQuery}`}
                                            title="Export CSV"
                                        >
                                            <FileText className="mr-1 size-3 text-sky-600 dark:text-sky-400" />
                                            CSV
                                        </a>
                                    </Button>
                                </div>
                            )}
                        </div>
                    </div>

                    {/* TAB 1: Posisi Saldo Stok Barang */}
                    {activeTab === 'stocks' && (
                        <>

                        {(() => {
                            const criticalCount = items.data.filter((item) => {
                                const cur = Number(
                                    item.stocks[0]?.quantity ?? 0,
                                );
                                const minC = Number(
                                    item.stock_standards[0]?.min_quantity ??
                                        item.min_stock ??
                                        0,
                                );
                                return minC > 0 && cur <= minC;
                            }).length;

                            return criticalCount > 0 ? (
                                <div className="flex items-center justify-between border-b border-rose-500/20 bg-rose-500/10 px-4 py-2.5 text-xs text-rose-700 dark:text-rose-300">
                                    <div className="flex items-center gap-2 font-medium">
                                        <AlertCircle className="size-4 shrink-0 text-rose-600 dark:text-rose-400" />
                                        <span>
                                            <strong>Perhatian:</strong> Terdapat{' '}
                                            {criticalCount} item dengan stok
                                            kritis (di bawah atau sama dengan
                                            standar minimal).
                                        </span>
                                    </div>
                                    <span className="text-[11px] font-semibold text-rose-600 dark:text-rose-400">
                                        Perlu tindakan segera
                                    </span>
                                </div>
                            ) : null;
                        })()}

                        <CardContent className="p-0">
                            <div className="overflow-x-auto">
                                <Table className="w-full text-left text-xs">
                                    <TableHeader className="border-b border-border/60 bg-muted/40 font-semibold tracking-wider text-muted-foreground uppercase">
                                        <TableRow>
                                            <TableHead className="w-12 px-3 py-3 text-center">
                                                #
                                            </TableHead>
                                            <TableHead className="px-4 py-3">
                                                Barang & SKU
                                            </TableHead>
                                            <TableHead className="px-3 py-3 text-center">
                                                Satuan
                                            </TableHead>
                                            <TableHead className="px-4 py-3 text-right">
                                                Stok Fisik
                                            </TableHead>
                                            <TableHead className="px-4 py-3 text-right">
                                                Standar Minimal
                                            </TableHead>
                                            <TableHead className="px-4 py-3 text-right">
                                                Standar Stok
                                            </TableHead>
                                            <TableHead className="px-3 py-3 text-center">
                                                Status
                                            </TableHead>
                                            <TableHead className="w-16 px-3 py-3 text-center">
                                                Aksi
                                            </TableHead>
                                        </TableRow>
                                    </TableHeader>
                                    <TableBody className="divide-y divide-border/50">
                                        {items.data.length === 0 ? (
                                            <TableRow>
                                                <TableCell
                                                    colSpan={8}
                                                    className="p-8 text-center text-muted-foreground"
                                                >
                                                    Tidak ada data barang yang
                                                    cocok.
                                                </TableCell>
                                            </TableRow>
                                        ) : (
                                            items.data.map((item, index) => {
                                                const current =
                                                    item.stocks[0]?.quantity ??
                                                    '0';
                                                const storeMinStandard =
                                                    item.stock_standards[0]
                                                        ?.min_quantity;
                                                const minCritical =
                                                    storeMinStandard ??
                                                    item.min_stock ??
                                                    '0';

                                                const storeTargetStandard =
                                                    item.stock_standards[0]
                                                        ?.standard_quantity;
                                                const targetStock =
                                                    storeTargetStandard ??
                                                    item.target_stock ??
                                                    minCritical;

                                                const isOutOfStock = Number(current) <= 0;
                                                const isCritical =
                                                    !isOutOfStock &&
                                                    Number(minCritical) > 0 &&
                                                    Number(current) <=
                                                        Number(minCritical);
                                                const isNeedRestock =
                                                    !isOutOfStock &&
                                                    !isCritical &&
                                                    Number(targetStock) > 0 &&
                                                    Number(current) <
                                                        Number(targetStock);
                                                const isAlert = isOutOfStock || isCritical;

                                                const rowNumber =
                                                    (currentPage - 1) *
                                                        perPage +
                                                    index +
                                                    1;

                                                return (
                                                    <DataTableRow
                                                        key={item.id}
                                                        className={`transition-colors ${isAlert ? 'bg-rose-500/5 hover:bg-rose-500/10' : 'hover:bg-muted/20'}`}
                                                     onOpen={() => openStockModal(item)}>
                                                        <TableCell className="px-3 py-3 text-center font-mono text-muted-foreground">
                                                            {rowNumber}
                                                        </TableCell>
                                                        <TableCell className="px-4 py-3">
                                                            <p className="font-semibold text-foreground">
                                                                {item.name}
                                                            </p>
                                                            <div className="flex flex-wrap items-center gap-1.5 font-mono text-[11px] text-muted-foreground">
                                                                <span>{item.sku}</span>
                                                                {item.category?.name && (
                                                                    <>
                                                                        <span>&bull;</span>
                                                                        <span className="inline-flex items-center rounded-sm bg-muted/80 px-1.5 py-0.5 font-sans text-[10px] font-medium text-muted-foreground">
                                                                            {item.category.name}
                                                                        </span>
                                                                    </>
                                                                )}
                                                                {item.is_active === false && (
                                                                    <span className="inline-flex items-center rounded-sm bg-slate-500/15 px-1.5 py-0.5 font-sans text-[10px] font-semibold text-slate-600 dark:text-slate-400">
                                                                        Nonaktif
                                                                    </span>
                                                                )}
                                                            </div>
                                                        </TableCell>
                                                        <TableCell className="px-3 py-3 text-center font-mono text-muted-foreground">
                                                            {item.unit.symbol}
                                                        </TableCell>
                                                        <TableCell
                                                            className={`px-4 py-3 text-right font-mono font-bold tabular-nums ${isAlert ? 'font-extrabold text-rose-600 dark:text-rose-400' : 'text-foreground'}`}
                                                        >
                                                            {formatQuantity(
                                                                current,
                                                            )}
                                                        </TableCell>
                                                        <TableCell className="px-4 py-3 text-right font-mono font-medium text-rose-600 tabular-nums dark:text-rose-400">
                                                            {formatQuantity(
                                                                minCritical,
                                                            )}
                                                        </TableCell>
                                                        <TableCell className="px-4 py-3 text-right font-mono text-foreground tabular-nums">
                                                            {formatQuantity(
                                                                targetStock,
                                                            )}
                                                        </TableCell>
                                                        <TableCell className="px-3 py-3 text-center">
                                                            {isOutOfStock ? (
                                                                <span className="inline-flex items-center gap-1 rounded-full border border-rose-600/30 bg-rose-600/15 px-2 py-0.5 text-[10px] font-bold text-rose-700 dark:text-rose-300">
                                                                    <AlertCircle className="size-3" />
                                                                    Habis (0)
                                                                </span>
                                                            ) : isCritical ? (
                                                                <span className="inline-flex items-center gap-1 rounded-full border border-rose-500/30 bg-rose-500/15 px-2 py-0.5 text-[10px] font-bold text-rose-600 dark:text-rose-400">
                                                                    <AlertCircle className="size-3" />
                                                                    Kritis (≤ Min)
                                                                </span>
                                                            ) : isNeedRestock ? (
                                                                <span className="inline-flex items-center gap-1 rounded-full border border-amber-500/30 bg-amber-500/15 px-2 py-0.5 text-[10px] font-semibold text-amber-600 dark:text-amber-400">
                                                                    <Clock className="size-3" />
                                                                    Perlu Restock
                                                                </span>
                                                            ) : (
                                                                <span className="inline-flex items-center gap-1 rounded-full border border-emerald-500/30 bg-emerald-500/15 px-2 py-0.5 text-[10px] font-semibold text-emerald-600 dark:text-emerald-400">
                                                                    <CheckCircle2 className="size-3" />
                                                                    Aman
                                                                </span>
                                                            )}
                                                        </TableCell>
                                                        <TableCell className="px-3 py-3 text-center">
                                                            <DropdownMenu>
                                                                <DropdownMenuTrigger
                                                                    asChild
                                                                >
                                                                    <Button
                                                                        variant="ghost"
                                                                        size="icon"
                                                                        className="size-7"
                                                                    >
                                                                        <MoreHorizontal className="size-3.5" />
                                                                        <span className="sr-only">
                                                                            Aksi
                                                                        </span>
                                                                    </Button>
                                                                </DropdownMenuTrigger>
                                                                <DropdownMenuContent
                                                                    align="end"
                                                                    className="w-48"
                                                                >
                                                                    <DropdownMenuLabel className="text-xs">
                                                                        Aksi
                                                                        Inventaris
                                                                    </DropdownMenuLabel>
                                                                    <DropdownMenuSeparator />
                                                                    <DropdownMenuItem
                                                                        onClick={() =>
                                                                            openStockModal(
                                                                                item,
                                                                            )
                                                                        }
                                                                        className="cursor-pointer text-xs"
                                                                    >
                                                                        Sesuaikan
                                                                        Stok
                                                                    </DropdownMenuItem>
                                                                    <DropdownMenuItem
                                                                        onClick={() =>
                                                                            setStandardModalItem(
                                                                                item,
                                                                            )
                                                                        }
                                                                        className="cursor-pointer text-xs"
                                                                    >
                                                                        Atur Standar Stok
                                                                    </DropdownMenuItem>
                                                                </DropdownMenuContent>
                                                            </DropdownMenu>
                                                        </TableCell>
                                                    </DataTableRow>
                                                );
                                            })
                                        )}
                                    </TableBody>
                                </Table>
                            </div>

                            <div className="border-t border-border/50 p-3">
                                <PaginationLinks pagination={items} />
                            </div>
                        </CardContent>
                    </>
                )}

                {/* TAB 2: Riwayat Tambah Stok & Mutasi */}
                {activeTab === 'history' && (
                    <CardContent className="p-0">
                            <div className="overflow-x-auto">
                                <Table className="w-full text-left text-xs">
                                    <TableHeader className="border-b border-border/60 bg-muted/40 font-semibold tracking-wider text-muted-foreground uppercase">
                                        <TableRow>
                                            <TableHead className="w-12 px-3 py-3 text-center">#</TableHead>
                                            <TableHead className="px-4 py-3">Referensi & Tanggal</TableHead>
                                            <TableHead className="px-4 py-3">Barang & SKU</TableHead>
                                            <TableHead className="px-3 py-3 text-center">Tipe</TableHead>
                                            <TableHead className="px-4 py-3 text-right">Perubahan</TableHead>
                                            <TableHead className="px-4 py-3">Alasan & Oleh</TableHead>
                                            <TableHead className="w-16 px-3 py-3 text-center">Aksi</TableHead>
                                        </TableRow>
                                    </TableHeader>
                                    <TableBody className="divide-y divide-border/50">
                                        {movements.data.length === 0 ? (
                                            <TableRow>
                                                <TableCell
                                                    colSpan={7}
                                                    className="p-8 text-center text-muted-foreground"
                                                >
                                                    Belum ada riwayat pergerakan atau penambahan
                                                    stok untuk gudang pusat pada periode ini.
                                                </TableCell>
                                            </TableRow>
                                        ) : (
                                            movements.data.map((movement, index) => {
                                                const movPage = movements.current_page || 1;
                                                const movPerPage = movements.per_page || 20;
                                                const diff = Number(movement.quantity_difference);
                                                const itemSummary =
                                                    movement.items && movement.items.length > 1
                                                        ? movement.items.map((it) => it.name).join(', ')
                                                        : null;
                                                const formattedDate = new Intl.DateTimeFormat('id-ID', {
                                                    day: '2-digit',
                                                    month: 'short',
                                                    year: 'numeric',
                                                    hour: '2-digit',
                                                    minute: '2-digit',
                                                }).format(new Date(movement.created_at));

                                                return (
                                                    <DataTableRow
                                                        key={movement.id}
                                                        aria-label={`Detail transaksi ${movement.batch_number || movement.item?.name || movement.id}`}
                                                        onOpen={() => setDetailMovement(movement)}
                                                    >
                                                        <TableCell className="px-3 py-3 text-center font-mono text-muted-foreground tabular-nums">
                                                            {(movPage - 1) * movPerPage + index + 1}
                                                        </TableCell>
                                                        <TableCell className="px-4 py-3 whitespace-nowrap">
                                                            <p className="font-mono font-semibold text-foreground">
                                                                {movement.batch_number || `MOV-${movement.id}`}
                                                            </p>
                                                            <p className="text-[11px] text-muted-foreground">
                                                                {formattedDate}
                                                            </p>
                                                        </TableCell>
                                                        <TableCell className="max-w-64 px-4 py-3">
                                                            <p className="truncate font-medium text-foreground">
                                                                {movement.item?.name ?? '—'}
                                                            </p>
                                                            <p className="truncate text-[11px] text-muted-foreground">
                                                                {itemSummary ? itemSummary : (
                                                                    <span className="font-mono">{movement.item?.sku ?? '—'}</span>
                                                                )}
                                                            </p>
                                                        </TableCell>
                                                        <TableCell className="px-3 py-3 text-center whitespace-nowrap">
                                                            {getMovementTypeBadge(movement.movement_type)}
                                                        </TableCell>
                                                        <TableCell className="px-4 py-3 text-right whitespace-nowrap">
                                                            <p
                                                                className={`font-mono font-semibold tabular-nums ${
                                                                    diff < 0
                                                                        ? 'text-rose-600 dark:text-rose-400'
                                                                        : diff > 0
                                                                            ? 'text-emerald-600 dark:text-emerald-400'
                                                                            : 'text-muted-foreground'
                                                                }`}
                                                            >
                                                                {diff > 0 ? `+${formatQuantity(diff)}` : formatQuantity(diff)}
                                                                {movement.item?.unit ? ` ${movement.item.unit}` : ''}
                                                            </p>
                                                            {movement.previous_quantity !== null &&
                                                                movement.previous_quantity !== undefined &&
                                                                movement.new_quantity !== null &&
                                                                movement.new_quantity !== undefined && (
                                                                    <p className="font-mono text-[10px] text-muted-foreground tabular-nums">
                                                                        {formatQuantity(movement.previous_quantity)} → {formatQuantity(movement.new_quantity)}
                                                                    </p>
                                                                )}
                                                        </TableCell>
                                                        <TableCell className="max-w-64 px-4 py-3">
                                                            <p className="truncate text-foreground" title={movement.reason}>
                                                                {movement.reason}
                                                            </p>
                                                            <p className="truncate text-[11px] text-muted-foreground">
                                                                {[movement.creator?.name, movement.supplier?.name]
                                                                    .filter(Boolean)
                                                                    .join(' · ') || 'Sistem'}
                                                            </p>
                                                        </TableCell>
                                                        <TableCell className="px-3 py-3 text-center">
                                                            <Button
                                                                type="button"
                                                                variant="ghost"
                                                                size="icon"
                                                                className="size-8"
                                                                aria-label="Detail Transaksi"
                                                                onClick={() => setDetailMovement(movement)}
                                                            >
                                                                <Eye className="size-3.5" />
                                                            </Button>
                                                        </TableCell>
                                                    </DataTableRow>
                                                );
                                            })
                                        )}
                                    </TableBody>
                                </Table>
                            </div>

                            <div className="border-t border-border/50 p-3">
                                <PaginationLinks pagination={movements} pageName="movement_page" />
                            </div>
                        </CardContent>
                    )}
                </Card>
            </main>

            {/* Modal: Tambah Stok Kolektif (Bulk Stock) */}
            <Drawer open={bulkModalOpen} onOpenChange={setBulkModalOpen}>
                <DrawerContent className="sm:max-w-3xl">
                    <DrawerHeader>
                        <DrawerTitle className="flex items-center gap-2 text-base font-semibold">
                            <PlusCircle className="size-4 text-primary" />
                            Tambah Stok Kolektif
                        </DrawerTitle>
                    </DrawerHeader>
                    <form
                        onSubmit={handleBulkSubmit}
                        className="flex min-h-0 flex-1 flex-col"
                    >
                        <DrawerBody>
                            {bulkError && (
                                <div className="flex items-center gap-2 rounded-md border border-destructive/30 bg-destructive/10 p-2.5 text-xs text-destructive">
                                <AlertCircle className="size-4 shrink-0" />
                                <span>{bulkError}</span>
                            </div>
                            )}

                            <div className="grid grid-cols-1 gap-3 sm:grid-cols-2">
                            <div className="space-y-1.5">
                                <Label className="text-xs font-medium text-foreground">
                                    Tipe Penyesuaian
                                </Label>
                                <select
                                    value={bulkMovementType}
                                    onChange={(e) =>
                                        setBulkMovementType(e.target.value)
                                    }
                                    className="form-select-custom h-9 w-full text-xs"
                                    required
                                >
                                    {movementTypes.map((type) => (
                                        <option
                                            key={type.value}
                                            value={type.value}
                                        >
                                            {type.label}
                                        </option>
                                    ))}
                                </select>
                            </div>

                            <div className="space-y-1.5">
                                <Label className="text-xs font-medium text-foreground">
                                    Supplier
                                </Label>
                                <select
                                    value={bulkSupplierId}
                                    onChange={(e) =>
                                        setBulkSupplierId(e.target.value)
                                    }
                                    className="form-select-custom h-9 w-full text-xs"
                                >
                                    <option value="">
                                        Tanpa supplier / Internal
                                    </option>
                                    {suppliers.map((s) => (
                                        <option key={s.id} value={s.id}>
                                            {s.code} — {s.name}
                                        </option>
                                    ))}
                                </select>
                            </div>
                        </div>

                            <div className="grid grid-cols-1 gap-3 sm:grid-cols-2">
                            <div className="space-y-1.5">
                                <Label className="text-xs font-medium text-foreground">
                                    Alasan Penambahan *
                                </Label>
                                <Input
                                    value={bulkReason}
                                    onChange={(e) =>
                                        setBulkReason(e.target.value)
                                    }
                                    required
                                    placeholder="Alasan penambahan stok"
                                    className="h-9 text-xs"
                                />
                            </div>

                            <div className="space-y-1.5">
                                <Label className="text-xs font-medium text-foreground">
                                    No. Referensi / Catatan
                                </Label>
                                <Input
                                    value={bulkNotes}
                                    onChange={(e) =>
                                        setBulkNotes(e.target.value)
                                    }
                                    placeholder="No. surat jalan, nota, dll."
                                    className="h-9 text-xs"
                                />
                            </div>
                        </div>

                            {/* Dynamic Multi-Item Table (Murni Kuantitas) */}
                            <div className="space-y-2 pt-1">
                            <div className="flex items-center justify-between">
                                <Label className="text-xs font-semibold text-foreground">
                                    Daftar Barang ({bulkRows.length})
                                </Label>
                                <Button
                                    type="button"
                                    variant="outline"
                                    size="sm"
                                    onClick={handleAddBulkRow}
                                    className="h-7 gap-1 text-xs font-medium"
                                >
                                    <Plus className="size-3" />
                                    Tambah Baris
                                </Button>
                            </div>

                            <div className="overflow-x-auto rounded-lg border border-border/60">
                                <Table className="w-full min-w-[360px] text-left text-xs">
                                    <TableHeader className="border-b border-border/50 bg-muted/40 text-[11px] font-semibold text-muted-foreground uppercase">
                                        <TableRow>
                                            <TableHead className="px-3 py-2">
                                                Barang
                                            </TableHead>
                                            <TableHead className="w-36 px-3 py-2 text-right">
                                                Jumlah (+Qty)
                                            </TableHead>
                                            <TableHead className="w-10 px-2 py-2 text-center"></TableHead>
                                        </TableRow>
                                    </TableHeader>
                                    <TableBody className="divide-y divide-border/50">
                                        {bulkRows.length === 0 ? (
                                            <TableRow>
                                                <TableCell
                                                    colSpan={3}
                                                    className="p-4 text-center text-muted-foreground"
                                                >
                                                    Belum ada baris barang. Klik
                                                    &quot;Tambah Baris&quot;.
                                                </TableCell>
                                            </TableRow>
                                        ) : (
                                            bulkRows.map((row, index) => {
                                                const currentItem =
                                                    allItems.find(
                                                        (it) =>
                                                            it.id ===
                                                            row.item_id,
                                                    );
                                                return (
                                                    <TableRow
                                                        key={index}
                                                        className="hover:bg-muted/10"
                                                    >
                                                        <TableCell className="px-3 py-2">
                                                            <CatalogItemSelect
                                                                name={`bulk_items[${index}][item_id]`}
                                                                value={String(
                                                                    row.item_id ||
                                                                        '',
                                                                )}
                                                                onChange={(
                                                                    itemId,
                                                                ) =>
                                                                    handleBulkItemChange(
                                                                        index,
                                                                        Number(
                                                                            itemId,
                                                                        ),
                                                                    )
                                                                }
                                                                items={allItems}
                                                                required
                                                                placeholder="Pilih atau cari barang..."
                                                                className="w-full"
                                                            />
                                                        </TableCell>
                                                        <TableCell className="px-3 py-2 text-right">
                                                            <div className="flex items-center justify-end gap-1.5">
                                                                <Input
                                                                    type="number"
                                                                    min="1"
                                                                    step="1"
                                                                    value={
                                                                        row.quantity
                                                                    }
                                                                    onChange={(
                                                                        e,
                                                                    ) =>
                                                                        handleBulkQtyChange(
                                                                            index,
                                                                            Number(
                                                                                e
                                                                                    .target
                                                                                    .value,
                                                                            ),
                                                                        )
                                                                    }
                                                                    required
                                                                    className="h-9 w-24 text-right font-mono text-xs font-bold tabular-nums"
                                                                />
                                                                <span className="w-8 truncate text-left font-mono text-[11px] text-muted-foreground">
                                                                    {
                                                                        currentItem
                                                                            ?.unit
                                                                            .symbol
                                                                    }
                                                                </span>
                                                            </div>
                                                        </TableCell>
                                                        <TableCell className="px-2 py-2 text-center">
                                                            <Button
                                                                type="button"
                                                                variant="ghost"
                                                                size="icon"
                                                                onClick={() =>
                                                                    handleRemoveBulkRow(
                                                                        index,
                                                                    )
                                                                }
                                                                className="size-7 text-muted-foreground hover:text-destructive"
                                                            >
                                                                <Trash2 className="size-3.5" />
                                                            </Button>
                                                        </TableCell>
                                                    </TableRow>
                                                );
                                            })
                                        )}
                                    </TableBody>
                                </Table>
                            </div>

                            {/* Summary Footer */}
                            <div className="flex items-center justify-between rounded-lg border border-border/50 bg-muted/20 px-3 py-2.5 text-xs">
                                <span className="text-muted-foreground">
                                    Total:{' '}
                                    <strong className="font-mono text-foreground">
                                        {bulkRows.length} item
                                    </strong>
                                </span>
                                <span className="text-muted-foreground">
                                    Total Unit:{' '}
                                    <strong className="font-mono font-bold text-primary">
                                        +{totalBulkQuantity}
                                    </strong>
                                </span>
                            </div>
                        </div>
                        </DrawerBody>
                        <DrawerFooter>
                            <Button
                                type="button"
                                variant="outline"
                                size="sm"
                                onClick={() => setBulkModalOpen(false)}
                            >Tutup</Button>
                            <Button
                                type="submit"
                                size="sm"
                                disabled={
                                    bulkSubmitting || bulkRows.length === 0
                                }
                                className="font-medium"
                            >
                                {bulkSubmitting
                                    ? 'Menyimpan...'
                                    : 'Simpan Semua Stok (+)'}
                            </Button>
                        </DrawerFooter>
                    </form>
                </DrawerContent>
            </Drawer>

            {/* Drawer: Sesuaikan Stok Tunggal */}
            <Drawer
                open={!!stockModalItem}
                onOpenChange={(open) => !open && setStockModalItem(null)}
            >
                <DrawerContent>
                    <DrawerHeader>
                        <DrawerTitle className="text-base font-semibold">
                            Sesuaikan Stok Barang
                        </DrawerTitle>
                        <DrawerDescription className="text-xs">
                            {stockModalItem
                                ? `${stockModalItem.sku} — ${stockModalItem.name} (${stockModalItem.unit.symbol})`
                                : ''}
                        </DrawerDescription>
                    </DrawerHeader>
                    {stockModalItem && (() => {
                        const currentQty = Number(stockModalItem.stocks[0]?.quantity ?? 0);
                        const parsedQty = Number.parseInt(stockQtyInput, 10);
                        const validQty = Number.isFinite(parsedQty) && parsedQty >= 0 ? parsedQty : null;
                        const deltaQty = validQty === null
                            ? 0
                            : stockMode === 'add'
                                ? validQty
                                : validQty - currentQty;
                        const nextQty = stockMode === 'add'
                            ? currentQty + Math.max(0, deltaQty)
                            : (validQty ?? currentQty);
                        const setTypes = movementTypes.filter((type) =>
                            ['CORRECTION', 'MANUAL_UPDATE', 'OPENING_BALANCE', 'OTHER'].includes(type.value),
                        );

                        return (
                            <Form
                                key={`${stockModalItem.id}-${stockMode}`}
                                action="/central/inventory/stock"
                                method="put"
                                onSuccess={() => setStockModalItem(null)}
                                className="flex min-h-0 flex-1 flex-col"
                            >
                                <DrawerBody className="space-y-4">
                                    <input
                                        type="hidden"
                                        name="store_id"
                                        value={selectedStoreId ?? ''}
                                    />
                                    <input
                                        type="hidden"
                                        name="item_id"
                                        value={stockModalItem.id}
                                    />
                                    <input
                                        type="hidden"
                                        name="movement_type"
                                        value={stockMode === 'add' ? 'STOCK_IN' : stockSetType}
                                    />

                                    {/* Live Summary */}
                                    <div className="grid grid-cols-3 divide-x divide-border/60 overflow-hidden rounded-lg border border-border/70 bg-muted/30">
                                        <div className="p-3 text-center">
                                            <span className="block text-[10px] font-medium tracking-wider text-muted-foreground uppercase">
                                                Saat Ini
                                            </span>
                                            <span className="mt-0.5 block font-mono text-base font-semibold text-foreground tabular-nums">
                                                {formatQuantity(currentQty)}
                                            </span>
                                        </div>
                                        <div className="p-3 text-center">
                                            <span className="block text-[10px] font-medium tracking-wider text-muted-foreground uppercase">
                                                Perubahan
                                            </span>
                                            <span
                                                className={`mt-0.5 block font-mono text-base font-semibold tabular-nums ${
                                                    deltaQty > 0
                                                        ? 'text-emerald-600 dark:text-emerald-400'
                                                        : deltaQty < 0
                                                            ? 'text-rose-600 dark:text-rose-400'
                                                            : 'text-muted-foreground'
                                                }`}
                                            >
                                                {deltaQty > 0 ? `+${formatQuantity(deltaQty)}` : formatQuantity(deltaQty)}
                                            </span>
                                        </div>
                                        <div className="p-3 text-center">
                                            <span className="block text-[10px] font-medium tracking-wider text-muted-foreground uppercase">
                                                Stok Akhir
                                            </span>
                                            <span className="mt-0.5 block font-mono text-base font-bold text-primary tabular-nums">
                                                {formatQuantity(nextQty)}
                                            </span>
                                        </div>
                                    </div>

                                    {/* Mode Switch */}
                                    <div className="grid grid-cols-2 gap-1 rounded-lg bg-muted p-1">
                                        <button
                                            type="button"
                                            onClick={() => {
                                                setStockMode('add');
                                                setStockQtyInput('');
                                            }}
                                            className={`rounded-md px-3 py-2 text-xs font-semibold transition-all ${
                                                stockMode === 'add'
                                                    ? 'bg-background text-foreground shadow-xs'
                                                    : 'text-muted-foreground hover:text-foreground'
                                            }`}
                                        >
                                            + Tambah Stok
                                        </button>
                                        <button
                                            type="button"
                                            onClick={() => {
                                                setStockMode('set');
                                                setStockQtyInput(String(currentQty));
                                            }}
                                            className={`rounded-md px-3 py-2 text-xs font-semibold transition-all ${
                                                stockMode === 'set'
                                                    ? 'bg-background text-foreground shadow-xs'
                                                    : 'text-muted-foreground hover:text-foreground'
                                            }`}
                                        >
                                            = Set Stok Opname
                                        </button>
                                    </div>

                                    <div className={`grid grid-cols-1 gap-3 ${stockMode === 'set' ? 'sm:grid-cols-2' : ''}`}>
                                        <div className="space-y-1.5">
                                            <Label className="text-xs font-semibold">
                                                {stockMode === 'add'
                                                    ? `Jumlah Ditambahkan (${stockModalItem.unit.symbol}) *`
                                                    : `Jumlah Stok Fisik Baru (${stockModalItem.unit.symbol}) *`}
                                            </Label>
                                            <Input
                                                name="quantity"
                                                type="number"
                                                min={stockMode === 'add' ? '1' : '0'}
                                                step="1"
                                                value={stockQtyInput}
                                                onChange={(e) => setStockQtyInput(e.target.value)}
                                                placeholder={stockMode === 'add' ? 'Contoh: 50' : String(currentQty)}
                                                required
                                                autoFocus
                                                className="h-9 text-xs font-medium tabular-nums"
                                            />
                                        </div>

                                        {stockMode === 'set' && (
                                            <div className="space-y-1.5">
                                                <Label className="text-xs font-semibold">
                                                    Jenis Koreksi
                                                </Label>
                                                <select
                                                    value={stockSetType}
                                                    onChange={(e) => setStockSetType(e.target.value)}
                                                    className="form-select-custom h-9 w-full text-xs"
                                                >
                                                    {setTypes.map((type) => (
                                                        <option
                                                            key={type.value}
                                                            value={type.value}
                                                        >
                                                            {type.label}
                                                        </option>
                                                    ))}
                                                </select>
                                            </div>
                                        )}
                                    </div>

                                    <div className="space-y-1.5">
                                        <Label className="text-xs font-semibold">
                                            Supplier (Opsional)
                                        </Label>
                                        <select
                                            name="supplier_id"
                                            defaultValue=""
                                            className="form-select-custom h-9 w-full text-xs"
                                        >
                                            <option value="">Tanpa supplier</option>
                                            {suppliers.map((supplier) => (
                                                <option
                                                    key={supplier.id}
                                                    value={supplier.id}
                                                >
                                                    {supplier.code} — {supplier.name}
                                                </option>
                                            ))}
                                        </select>
                                    </div>

                                    <div className="space-y-1.5">
                                        <Label className="text-xs font-semibold">
                                            Alasan *
                                        </Label>
                                        <Input
                                            name="reason"
                                            required
                                            placeholder={
                                                stockMode === 'add'
                                                    ? 'Contoh: Stok masuk dari supplier'
                                                    : 'Contoh: Stok opname berkala / koreksi fisik'
                                            }
                                            className="h-9 text-xs"
                                        />
                                    </div>

                                    <div className="space-y-1.5">
                                        <Label className="text-xs font-semibold">
                                            Catatan Tambahan (Opsional)
                                        </Label>
                                        <Input
                                            name="notes"
                                            placeholder="Keterangan audit atau dokumen pendukung"
                                            className="h-9 text-xs"
                                        />
                                    </div>
                                </DrawerBody>
                                <DrawerFooter>
                                    <Button
                                        type="button"
                                        variant="outline"
                                        size="sm"
                                        onClick={() => setStockModalItem(null)}
                                    >
                                        Tutup
                                    </Button>
                                    <Button
                                        type="submit"
                                        size="sm"
                                        className="font-medium"
                                    >
                                        {stockMode === 'add' ? 'Tambah Stok' : 'Simpan Perubahan'}
                                    </Button>
                                </DrawerFooter>
                            </Form>
                        );
                    })()}
                </DrawerContent>
            </Drawer>

            {/* Modal: Atur Standar Minimum Khusus Toko */}
            <Drawer
                open={!!standardModalItem}
                onOpenChange={(open) => !open && setStandardModalItem(null)}
            >
                <DrawerContent>
                    <DrawerHeader>
                        <DrawerTitle className="text-base font-semibold">
                            Atur Standar Stok ({activeStore?.name ?? 'Gudang Pusat'})
                        </DrawerTitle>
                        <DrawerDescription className="text-xs">
                            {standardModalItem
                                ? `${standardModalItem.sku} — ${standardModalItem.name}`
                                : ''}
                        </DrawerDescription>
                    </DrawerHeader>
                    {standardModalItem && (
                        <Form
                            action="/central/inventory/standard"
                            method="put"
                            onSuccess={() => setStandardModalItem(null)}
                            className="flex min-h-0 flex-1 flex-col"
                        >
                            <DrawerBody>
                                <input
                                type="hidden"
                                name="store_id"
                                value={selectedStoreId ?? ''}
                            />
                                <input
                                type="hidden"
                                name="item_id"
                                value={standardModalItem.id}
                            />

                                <div className="space-y-1 rounded-lg border bg-muted/30 p-2.5 text-xs text-muted-foreground">
                                <div>
                                    Standar default master: Standar Minimal{' '}
                                    <strong className="font-mono text-rose-600 dark:text-rose-400">
                                        {formatQuantity(
                                            standardModalItem.min_stock ?? 0,
                                        )}
                                    </strong>
                                    {' | '}
                                    Standar Stok{' '}
                                    <strong className="font-mono text-primary">
                                        {formatQuantity(
                                            standardModalItem.target_stock ??
                                                standardModalItem.min_stock ??
                                                0,
                                        )}
                                    </strong>{' '}
                                    {standardModalItem.unit.symbol}
                                </div>
                            </div>

                                <div className="space-y-1">
                                <Label className="text-xs font-semibold">
                                    Standar Minimal (Batas Kritis) (
                                    {standardModalItem.unit.symbol})
                                </Label>
                                <Input
                                    name="min_quantity"
                                    type="number"
                                    min="0"
                                    step="1"
                                    defaultValue={
                                        standardModalItem.stock_standards[0]
                                            ?.min_quantity ??
                                        standardModalItem.min_stock ??
                                        '0'
                                    }
                                    required
                                    className="h-9 text-xs font-medium tabular-nums"
                                />

                            </div>

                                <div className="space-y-1">
                                <Label className="text-xs font-semibold">
                                    Standar Stok (Standard Stock) (
                                    {standardModalItem.unit.symbol})
                                </Label>
                                <Input
                                    name="standard_quantity"
                                    type="number"
                                    min="0"
                                    step="1"
                                    defaultValue={
                                        standardModalItem.stock_standards[0]
                                            ?.standard_quantity ??
                                        standardModalItem.target_stock ??
                                        standardModalItem.min_stock ??
                                        '0'
                                    }
                                    required
                                    className="h-9 text-xs font-medium tabular-nums"
                                />

                            </div>
                            </DrawerBody>
                            <DrawerFooter>
                                <Button
                                    type="button"
                                    variant="outline"
                                    size="sm"
                                    onClick={() => setStandardModalItem(null)}
                                >Tutup</Button>
                                <Button
                                    type="submit"
                                    size="sm"
                                    className="font-medium"
                                >
                                    Simpan Standar
                                </Button>
                            </DrawerFooter>
                        </Form>
                    )}</DrawerContent>
            </Drawer>

            {/* Modal Detail Transaksi Tambah Stok */}
            <Drawer
                open={!!detailMovement}
                onOpenChange={(open) => !open && setDetailMovement(null)}
            >
                <DrawerContent className="sm:max-w-3xl">
                    <DrawerHeader>
                        <div className="flex items-start justify-between gap-3">
                            <div className="space-y-1">
                                <div className="flex items-center gap-2">
                                    <DrawerTitle className="text-base font-semibold text-foreground">
                                        Rincian Transaksi Stok
                                    </DrawerTitle>
                                    {detailMovement?.batch_number && (
                                        <span className="rounded-md bg-primary/10 px-2 py-0.5 font-mono text-xs font-semibold text-primary">
                                            {detailMovement.batch_number}
                                        </span>
                                    )}
                                </div>
                                <DrawerDescription className="text-xs text-muted-foreground">
                                    Waktu:{' '}
                                    {detailMovement?.created_at
                                        ? new Date(
                                            detailMovement.created_at,
                                        ).toLocaleString('id-ID', {
                                            day: '2-digit',
                                            month: 'long',
                                            year: 'numeric',
                                            hour: '2-digit',
                                            minute: '2-digit',
                                        })
                                        : '—'}
                                </DrawerDescription>
                            </div>
                            {detailMovement &&
                                getMovementTypeBadge(
                                    detailMovement.movement_type,
                                )}
                        </div>

                        {/* Metadata Summary */}
                        <div className="mt-3 grid grid-cols-2 gap-2 rounded-lg border border-border/60 bg-background/80 p-2.5 text-xs sm:grid-cols-4">
                            <div>
                                <span className="text-[10px] font-semibold text-muted-foreground uppercase">
                                    Supplier
                                </span>
                                <p className="truncate font-medium text-foreground">
                                    {detailMovement?.supplier?.name ??
                                        'Internal'}
                                </p>
                            </div>
                            <div>
                                <span className="text-[10px] font-semibold text-muted-foreground uppercase">
                                    Petugas
                                </span>
                                <p className="truncate font-medium text-foreground">
                                    {detailMovement?.creator?.name ?? 'Sistem'}
                                </p>
                            </div>
                            <div>
                                <span className="text-[10px] font-semibold text-muted-foreground uppercase">
                                    Total Item
                                </span>
                                <p className="font-semibold text-foreground">
                                    {detailMovement?.total_items ??
                                        (detailMovement?.items?.length ||
                                            1)}{' '}
                                    Item
                                </p>
                            </div>
                            <div>
                                <span className="text-[10px] font-semibold text-muted-foreground uppercase">
                                    Total Perubahan
                                </span>
                                <p className="font-mono font-bold text-emerald-600 dark:text-emerald-400">
                                    {Number(
                                        detailMovement?.quantity_difference ??
                                            0,
                                    ) > 0
                                        ? `+`
                                        : ''}
                                    {formatQuantity(
                                        detailMovement?.quantity_difference ??
                                            0,
                                    )}
                                </p>
                            </div>
                        </div>

                        {detailMovement?.reason && (
                            <div className="mt-2 text-xs text-muted-foreground">
                                <span className="font-medium text-foreground">
                                    Alasan:
                                </span>{' '}
                                {detailMovement.reason}
                                {detailMovement.notes && (
                                    <span className="ml-2">
                                        ({detailMovement.notes})
                                    </span>
                                )}
                            </div>
                        )}
                    </DrawerHeader>
                    <DrawerBody><div className="space-y-4">
                        <h4 className="mb-2 text-xs font-semibold tracking-wider text-foreground uppercase">
                            Daftar Item Barang (
                            {detailMovement?.items?.length ??
                                (detailMovement ? 1 : 0)}
                            )
                        </h4>
                        <div className="overflow-x-auto rounded-lg border border-border/60">
                            <Table className="w-full text-left text-xs">
                                <TableHeader className="border-b border-border/60 bg-muted/40 font-semibold text-muted-foreground">
                                    <TableRow>
                                        <TableHead className="w-10 px-3 py-2 text-center">
                                            #
                                        </TableHead>
                                        <TableHead className="px-3 py-2">
                                            Item Barang
                                        </TableHead>
                                        <TableHead className="px-2 py-2 text-center">
                                            Satuan
                                        </TableHead>
                                        <TableHead className="px-3 py-2 text-right">
                                            Stok Sebelum
                                        </TableHead>
                                        <TableHead className="px-3 py-2 text-right">
                                            Perubahan
                                        </TableHead>
                                        <TableHead className="px-3 py-2 text-right">
                                            Stok Akhir
                                        </TableHead>
                                        <TableHead className="px-3 py-2 text-right">
                                            Biaya / Pcs
                                        </TableHead>
                                    </TableRow>
                                </TableHeader>
                                <TableBody className="divide-y divide-border/50">
                                    {(detailMovement?.items &&
                                    detailMovement.items.length > 0
                                        ? detailMovement.items
                                        : [
                                              {
                                                  id: detailMovement?.id ?? 0,
                                                  item_id:
                                                      detailMovement?.item
                                                          ?.id ?? 0,
                                                  sku:
                                                      detailMovement?.item
                                                          ?.sku ?? '—',
                                                  name:
                                                      detailMovement?.item
                                                          ?.name ?? '—',
                                                  unit:
                                                      detailMovement?.item
                                                          ?.unit ?? 'pcs',
                                                  previous_quantity: Number(
                                                      detailMovement?.previous_quantity ??
                                                          0,
                                                  ),
                                                  new_quantity: Number(
                                                      detailMovement?.new_quantity ??
                                                          0,
                                                  ),
                                                  quantity_difference: Number(
                                                      detailMovement?.quantity_difference ??
                                                          0,
                                                  ),
                                                  unit_cost: null,
                                              },
                                          ]
                                    ).map((itm, idx) => (
                                        <TableRow
                                            key={itm.id || idx}
                                            className="hover:bg-muted/10"
                                        >
                                            <TableCell className="px-3 py-2 text-center font-mono text-muted-foreground">
                                                {idx + 1}
                                            </TableCell>
                                            <TableCell className="px-3 py-2">
                                                <p className="font-semibold text-foreground">
                                                    {itm.name}
                                                </p>
                                                <p className="font-mono text-[10px] text-muted-foreground">
                                                    {itm.sku}
                                                </p>
                                            </TableCell>
                                            <TableCell className="px-2 py-2 text-center font-mono text-muted-foreground">
                                                {itm.unit}
                                            </TableCell>
                                            <TableCell className="px-3 py-2 text-right font-mono text-muted-foreground tabular-nums">
                                                {formatQuantity(
                                                    itm.previous_quantity,
                                                )}
                                            </TableCell>
                                            <TableCell className="px-3 py-2 text-right font-mono font-bold text-emerald-600 tabular-nums dark:text-emerald-400">
                                                {itm.quantity_difference > 0
                                                    ? `+${formatQuantity(itm.quantity_difference)}`
                                                    : formatQuantity(
                                                          itm.quantity_difference,
                                                      )}
                                            </TableCell>
                                            <TableCell className="px-3 py-2 text-right font-mono font-semibold text-foreground tabular-nums">
                                                {formatQuantity(
                                                    itm.new_quantity,
                                                )}
                                            </TableCell>
                                            <TableCell className="px-3 py-2 text-right font-mono text-muted-foreground tabular-nums">
                                                {itm.unit_cost !== null &&
                                                itm.unit_cost !== undefined
                                                    ? `Rp ${Number(itm.unit_cost).toLocaleString('id-ID')}`
                                                    : '—'}
                                            </TableCell>
                                        </TableRow>
                                    ))}
                                </TableBody>
                            </Table>
                        </div>
                    </div>
                    </DrawerBody>
                    <DrawerFooter>
                        <Button
                            variant="secondary"
                            size="sm"
                            onClick={() => setDetailMovement(null)}
                            className="h-8 px-4 text-xs font-medium"
                        >
                            Tutup
                        </Button>
                    </DrawerFooter>
                </DrawerContent>
            </Drawer>
        </>
    );
}

InventoryIndex.layout = {
    breadcrumbs: [
        { title: 'Portal Pusat', href: '/central/dashboard' },
        { title: 'Stok & Mutasi', href: '/central/inventory' },
    ],
};
