import { ConfirmationModal, ConfirmationContent, ConfirmationHeader, ConfirmationTitle, ConfirmationDescription, ConfirmationBody, ConfirmationFooter } from '@/components/common/confirmation-modal';
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from '@/components/ui/table';
import { Drawer, DrawerBody, DrawerClose, DrawerContent, DrawerFooter, DrawerHeader, DrawerTitle } from '@/components/common/drawer';
import { DataTableRow } from '@/components/common/data-table-row';

import { EmptyState } from '@/components/common/empty-state';
import { PageHeader } from '@/components/common/page-header';
import {
    PaginationLinks,
    type PaginationLink,
} from '@/components/common/pagination-links';
import { RecordCheckbox as Checkbox, RecordForm as Form, RecordInput as Input, RecordSelect, RecordView } from '@/components/common/record-fields';
import InputError from '@/components/input-error';
import { Badge } from '@/components/ui/badge';
import { Button } from '@/components/ui/button';
import { Card, CardContent, CardHeader, CardTitle } from '@/components/ui/card';
import { Head, Link, router } from '@inertiajs/react';
import {
    Boxes,
    Layers,
    MoreHorizontal,
    Pencil,
    Plus,
    Ruler,
    Search,
    Trash2,
} from 'lucide-react';
import { useState } from 'react';


import {
    DropdownMenu,
    DropdownMenuContent,
    DropdownMenuItem,
    DropdownMenuLabel,
    DropdownMenuSeparator,
    DropdownMenuTrigger,
} from '@/components/ui/dropdown-menu';

import { Label } from '@/components/ui/label';

type Option = {
    id: number;
    name: string;
    code?: string | null;
    symbol?: string;
    is_active: boolean;
};
type Item = {
    id: number;
    sku: string;
    name: string;
    cost_price?: number | null;
    min_stock?: number | null;
    target_stock?: number | null;
    is_active: boolean;
    category: Option;
    unit: Option;
};
type Props = {
    items: {
        data: Item[];
        links: PaginationLink[];
        current_page?: number;
        per_page?: number;
        total?: number;
    };
    categories: Option[];
    units: Option[];
    filters: {
        search: string;
        category_id?: string;
        unit_id?: string;
        status?: string;
    };
};

export default function ItemIndex({
    items,
    categories,
    units,
    filters,
}: Props) {
    const activeCategories = categories.filter((item) => item.is_active);
    const activeUnits = units.filter((item) => item.is_active);

    const [deleteError, setDeleteError] = useState('');
    const [categorySaving, setCategorySaving] = useState(false);
    const [unitSaving, setUnitSaving] = useState(false);
    const [detailMode, setDetailMode] = useState(false);
    const [createItemOpen, setCreateItemOpen] = useState(false);
    const [createCategoryOpen, setCreateCategoryOpen] = useState(false);
    const [createUnitOpen, setCreateUnitOpen] = useState(false);
    const [editingCategory, setEditingCategory] = useState<Option | null>(null);
    const [deletingCategory, setDeletingCategory] = useState<Option | null>(
        null,
    );
    const [isDeletingCategory, setIsDeletingCategory] = useState(false);
    const [editingItem, setEditingItem] = useState<Item | null>(null);
    const [deletingItem, setDeletingItem] = useState<Item | null>(null);
    const [isDeleting, setIsDeleting] = useState(false);

    const hasActiveFilters = Boolean(
        filters.search ||
        filters.category_id ||
        filters.unit_id ||
        filters.status,
    );

    const selectClass =
        'h-8 rounded-md border border-input bg-background px-2.5 py-1 text-xs shadow-2xs focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-ring';

    const currentPage = items.current_page || 1;
    const perPage = items.per_page || 15;

    return (
        <>
            <Head title="Master Katalog Item & Material — Tulola Purchasing" />
            <main className="flex flex-1 flex-col gap-5 p-4 md:p-6">
                <PageHeader
                    badge="Master"
                    title="Katalog Barang"
                    actions={
                        <div className="flex flex-wrap gap-2">
                            <Button
                                size="sm"
                                variant="outline"
                                className="h-8 text-xs"
                                onClick={() => setCreateUnitOpen(true)}
                            >
                                <Ruler className="mr-1.5 size-3.5 text-muted-foreground" />
                                Satuan Ukur
                            </Button>
                            <Button
                                size="sm"
                                variant="outline"
                                className="h-8 text-xs"
                                onClick={() => setCreateCategoryOpen(true)}
                            >
                                <Layers className="mr-1.5 size-3.5 text-muted-foreground" />
                                Kategori
                            </Button>
                            <Button
                                size="sm"
                                className="h-8 text-xs shadow-xs"
                                onClick={() => setCreateItemOpen(true)}
                            >
                                <Plus className="mr-1.5 size-3.5" />
                                Tambah Item
                            </Button>
                        </div>
                    }
                />

                {/* Main Full-Width Data Table Card */}
                <Card className="border-border/70 shadow-2xs">
                    <CardHeader className="border-b border-border/40 px-4 py-3">
                        <div className="flex flex-col gap-3 xl:flex-row xl:items-center xl:justify-between">
                            <div className="flex items-center gap-2">
                                <Boxes className="size-4 text-primary" />
                                <CardTitle className="text-sm font-semibold">
                                    Daftar Item ({items.total ?? items.data.length})
                                </CardTitle>
                            </div>

                            <Form
                                action="/central/items"
                                method="get"
                                className="flex flex-wrap items-center gap-2"
                            >
                                <div className="relative min-w-[180px] flex-1 sm:w-56 sm:flex-initial">
                                    <Search className="pointer-events-none absolute top-1/2 left-2.5 size-3.5 -translate-y-1/2 text-muted-foreground" />
                                    <Input
                                        name="search"
                                        defaultValue={filters.search}
                                        placeholder="Cari SKU atau nama item..."
                                        aria-label="Cari item"
                                        className="h-8 w-full pl-8 text-xs"
                                    />
                                </div>

                                <RecordSelect
                                    name="category_id"
                                    defaultValue={filters.category_id ?? ''}
                                    className={selectClass}
                                    aria-label="Filter kategori"
                                >
                                    <option value="">Semua Kategori</option>
                                    {categories.map((c) => (
                                        <option
                                                            key={c.id}
                                                            value={c.id}
                                                        >
                                                            {c.name}
                                                        </option>
                                    ))}
                                </RecordSelect>

                                <RecordSelect
                                    name="unit_id"
                                    defaultValue={filters.unit_id ?? ''}
                                    className={selectClass}
                                    aria-label="Filter satuan"
                                >
                                    <option value="">Semua Satuan</option>
                                    {units.map((u) => (
                                        <option
                                                            key={u.id}
                                                            value={u.id}
                                                        >
                                                            {u.name} ({u.symbol}
                                                            )
                                                        </option>
                                    ))}
                                </RecordSelect>

                                <RecordSelect
                                    name="status"
                                    defaultValue={filters.status ?? ''}
                                    className={selectClass}
                                    aria-label="Filter status"
                                >
                                    <option value="">Semua Status</option>
                                    <option value="active">Aktif</option>
                                    <option value="inactive">Nonaktif</option>
                                </RecordSelect>

                                <Button
                                    size="sm"
                                    type="submit"
                                    className="h-8 px-3 text-xs font-medium shadow-xs"
                                >
                                    Filter
                                </Button>

                                {hasActiveFilters && (
                                    <Button
                                        variant="ghost"
                                        size="sm"
                                        className="h-8 text-xs"
                                        asChild
                                    >
                                        <Link href="/central/items">Reset</Link>
                                    </Button>
                                )}
                            </Form>
                        </div>
                    </CardHeader>

                    <CardContent className="p-0">
                        {items.data.length === 0 ? (
                            <div className="p-8">
                                <EmptyState
                                    icon={Boxes}
                                    title={
                                        hasActiveFilters
                                            ? 'Tidak ada item yang sesuai filter'
                                            : 'Belum ada item dalam katalog'
                                    }
                                    description={
                                        hasActiveFilters
                                            ? 'Coba sesuaikan kata kunci pencarian atau ubah opsi filter kategori, satuan, dan status.'
                                            : 'Gunakan tombol Tambah Item untuk mendaftarkan perhiasan atau material baru.'
                                    }
                                    action={
                                        hasActiveFilters ? (
                                            <Button
                                                variant="outline"
                                                size="sm"
                                                asChild
                                                className="mt-2 text-xs"
                                            >
                                                <Link href="/central/items">
                                                    Reset Filter
                                                </Link>
                                            </Button>
                                        ) : undefined
                                    }
                                />
                            </div>
                        ) : (
                            <div className="overflow-x-auto">
                                <Table className="w-full border-collapse text-left text-xs">
                                    <TableHeader>
                                        <TableRow className="border-b border-border/60 bg-muted/30 font-medium text-muted-foreground">
                                            <TableHead className="w-12 px-3 py-2.5 text-center">
                                                #
                                            </TableHead>
                                            <TableHead className="px-3 py-2.5">
                                                Kode SKU
                                            </TableHead>
                                            <TableHead className="px-3 py-2.5">
                                                Nama Item / Perhiasan
                                            </TableHead>
                                            <TableHead className="px-3 py-2.5">
                                                Kategori
                                            </TableHead>
                                            <TableHead className="px-3 py-2.5">
                                                Satuan
                                            </TableHead>
                                            <TableHead className="px-3 py-2.5 text-right">
                                                Harga Pokok Acuan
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
                                        {items.data.map((item, idx) => (
                                            <DataTableRow
                                                key={item.id}
                                                className="transition-colors hover:bg-muted/30"
                                             onOpen={() => { setDetailMode(true); setEditingItem(item); }}>
                                                <TableCell className="px-3 py-2.5 text-center font-mono text-[11px] text-muted-foreground">
                                                    {(currentPage - 1) *
                                                        perPage +
                                                        idx +
                                                        1}
                                                </TableCell>
                                                <TableCell className="px-3 py-2.5 font-mono text-[11px] font-semibold text-primary">
                                                    {item.sku}
                                                </TableCell>
                                                <TableCell className="px-3 py-2.5 font-semibold text-foreground">
                                                    {item.name}
                                                </TableCell>
                                                <TableCell className="px-3 py-2.5">
                                                    <span className="rounded-md bg-muted px-2 py-0.5 text-[11px] font-medium text-foreground">
                                                        {item.category.name}
                                                    </span>
                                                </TableCell>
                                                <TableCell className="px-3 py-2.5 font-mono text-muted-foreground">
                                                    {item.unit.symbol ??
                                                        item.unit.name}
                                                </TableCell>
                                                <TableCell className="px-3 py-2.5 text-right font-mono text-[11px] text-foreground tabular-nums">
                                                    Rp{' '}
                                                    {Number(
                                                        item.cost_price || 0,
                                                    ).toLocaleString('id-ID')}
                                                </TableCell>
                                                <TableCell className="px-3 py-2.5 text-center">
                                                    <Badge
                                                        variant={
                                                            item.is_active
                                                                ? 'default'
                                                                : 'secondary'
                                                        }
                                                        className="text-[10px]"
                                                    >
                                                        {item.is_active
                                                            ? 'Aktif'
                                                            : 'Nonaktif'}
                                                    </Badge>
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
                                                                Pilihan
                                                            </DropdownMenuLabel>
                                                            <DropdownMenuItem onClick={() => { setDetailMode(true); setEditingItem(item); }}>Detail Barang</DropdownMenuItem>
                                                            <DropdownMenuItem
                                                                onClick={() => { setDetailMode(false); setEditingItem(item); }}
                                                                className="cursor-pointer"
                                                            >
                                                                <Pencil className="mr-2 size-3.5" />
                                                                Edit Item
                                                            </DropdownMenuItem>
                                                            <DropdownMenuSeparator />
                                                            <DropdownMenuItem
                                                                onClick={() =>
                                                                    setDeletingItem(
                                                                        item,
                                                                    )
                                                                }
                                                                className="cursor-pointer text-destructive focus:text-destructive"
                                                            >
                                                                <Trash2 className="mr-2 size-3.5" />
                                                                Hapus Item
                                                            </DropdownMenuItem>
                                                        </DropdownMenuContent>
                                                    </DropdownMenu>
                                                </TableCell>
                                            </DataTableRow>
                                        ))}
                                    </TableBody>
                                </Table>
                            </div>
                        )}
                        <div className="border-t border-border/40 p-3">
                            <PaginationLinks pagination={items} />
                        </div>
                    </CardContent>
                </Card>

                {/* Drawer: Create Item */}
                <Drawer open={createItemOpen} onOpenChange={setCreateItemOpen}>
                    <DrawerContent className="sm:max-w-2xl">
                        <DrawerHeader>
                            <DrawerTitle className="text-base font-semibold">
                                Tambah Item Katalog Baru
                            </DrawerTitle>
                        </DrawerHeader>
                        <Form
                            action="/central/items"
                            method="post"
                            className="flex min-h-0 flex-1 flex-col"
                            onSuccess={() => setCreateItemOpen(false)}
                            resetOnSuccess
                        >
                            {({ errors, processing }) => (
                                <>
                                    <DrawerBody>
                                        <div className="space-y-1">
                                        <Label className="text-xs font-medium">
                                            Kode SKU *
                                        </Label>
                                        <Input
                                            name="sku"
                                            className="h-8.5 font-mono text-xs"
                                            placeholder="JW-RNG-001"
                                            required
                                        />
                                        <InputError message={errors.sku} />
                                    </div>

                                        <div className="space-y-1">
                                        <Label className="text-xs font-medium">
                                            Nama Item / Material *
                                        </Label>
                                        <Input
                                            name="name"
                                            className="h-8.5 text-xs"
                                            placeholder="Cincin Subeng Perak"
                                            required
                                        />
                                        <InputError message={errors.name} />
                                    </div>

                                        <div className="grid grid-cols-1 gap-3 sm:grid-cols-2">
                                            <div className="space-y-1">
                                                <Label className="text-xs font-medium">
                                                    Kategori *
                                                </Label>
                                                <RecordSelect
                                                    name="item_category_id"
                                                    className="form-select-custom h-8.5 w-full text-xs"
                                                    required
                                                >
                                                    <option value="">
                                                    Pilih Kategori
                                                </option>
                                                    {activeCategories.map((c) => (
                                                        <option
                                                            key={c.id}
                                                            value={c.id}
                                                        >
                                                            {c.name}
                                                        </option>
                                                    ))}
                                                </RecordSelect>
                                                <InputError
                                                    message={
                                                        errors.item_category_id
                                                    }
                                                />
                                            </div>

                                            <div className="space-y-1">
                                                <Label className="text-xs font-medium">
                                                Satuan Standar *
                                            </Label>
                                                <RecordSelect
                                                    name="unit_id"
                                                    className="form-select-custom h-8.5 w-full text-xs"
                                                    required
                                                >
                                                    <option value="">
                                                    Pilih Satuan
                                                </option>
                                                    {activeUnits.map((u) => (
                                                        <option
                                                            key={u.id}
                                                            value={u.id}
                                                        >
                                                            {u.name} ({u.symbol}
                                                            )
                                                        </option>
                                                    ))}
                                                </RecordSelect>
                                                <InputError
                                                    message={errors.unit_id}
                                                />
                                            </div>
                                        </div>

                                        <div className="space-y-1">
                                        <Label className="text-xs font-medium">
                                            Harga Pokok Acuan (Rp)
                                        </Label>
                                        <Input
                                            name="cost_price"
                                            type="number"
                                            min="0"
                                            step="1"
                                            placeholder="0"
                                            className="h-8.5 font-mono text-xs"
                                        />
                                        <InputError
                                            message={errors.cost_price}
                                        />
                                    </div>



                                        <label className="flex items-center gap-2 pt-1 text-xs">
                                            <Input
                                                type="hidden"
                                                name="is_active"
                                                value="0"
                                            />
                                            <Checkbox
                                                name="is_active"
                                                value="1"
                                                defaultChecked
                                            />
                                            <span>Item Langsung Aktif</span>
                                        </label>
                                    </DrawerBody>
                                    <DrawerFooter>
                                        <Button
                                            type="button"
                                            variant="outline"
                                            size="sm"
                                            className="h-8 text-xs"
                                            onClick={() =>
                                                setCreateItemOpen(false)
                                            }
                                        >Tutup</Button>
                                        <Button
                                            type="submit"
                                            size="sm"
                                            className="h-8 text-xs font-medium"
                                            disabled={processing}
                                        >
                                            Simpan Item
                                        </Button>
                                    </DrawerFooter>
                                </>
                            )}
                        </Form>
                    </DrawerContent>
                </Drawer>

                {/* Drawer: Edit Item */}
                {editingItem && (
                    <RecordView readOnly={detailMode}>
                        <Drawer
                            open={!!editingItem}
                            onOpenChange={(open) => !open && setEditingItem(null)}
                        >
                            <DrawerContent className="sm:max-w-2xl">
                                <DrawerHeader>
                                    <DrawerTitle className="text-base font-semibold">
                                        {detailMode ? 'Detail' : 'Edit'} Item: {editingItem.sku}
                                    </DrawerTitle>
                                </DrawerHeader>
                                <Form
                                    action={`/central/items/${editingItem.id}`}
                                    method="put"
                                    className="flex min-h-0 flex-1 flex-col"
                                    onSuccess={() => setEditingItem(null)}
                                >
                                    {({ errors, processing }) => (
                                        <>
                                            <DrawerBody>
                                                <div className="space-y-1">
                                            <Label className="text-xs font-medium">
                                                Kode SKU *
                                            </Label>
                                            <Input
                                                name="sku"
                                                defaultValue={editingItem.sku}
                                                className="h-8.5 font-mono text-xs"
                                                required
                                            />
                                            <InputError message={errors.sku} />
                                        </div>

                                                <div className="space-y-1">
                                            <Label className="text-xs font-medium">
                                                Nama Item *
                                            </Label>
                                            <Input
                                                name="name"
                                                defaultValue={editingItem.name}
                                                className="h-8.5 text-xs"
                                                required
                                            />
                                            <InputError message={errors.name} />
                                        </div>

                                                <div className="grid grid-cols-1 gap-3 sm:grid-cols-2">
                                                    <div className="space-y-1">
                                                        <Label className="text-xs font-medium">
                                                    Kategori *
                                                </Label>
                                                        <RecordSelect
                                                            name="item_category_id"
                                                            defaultValue={
                                                                editingItem.category.id
                                                            }
                                                            className="form-select-custom h-8.5 w-full text-xs"
                                                        >
                                                            {categories.map((c) => (
                                                                <option
                                                            key={c.id}
                                                            value={c.id}
                                                        >
                                                            {c.name}
                                                        </option>
                                                            ))}
                                                        </RecordSelect>
                                                        <InputError
                                                    message={
                                                        errors.item_category_id
                                                    }
                                                />
                                                    </div>

                                                    <div className="space-y-1">
                                                        <Label className="text-xs font-medium">
                                                    Satuan *
                                                </Label>
                                                        <RecordSelect
                                                            name="unit_id"
                                                            defaultValue={
                                                                editingItem.unit.id
                                                            }
                                                            className="form-select-custom h-8.5 w-full text-xs"
                                                        >
                                                            {units.map((u) => (
                                                                <option
                                                            key={u.id}
                                                            value={u.id}
                                                        >
                                                            {u.name} ({u.symbol}
                                                            )
                                                        </option>
                                                            ))}
                                                        </RecordSelect>
                                                        <InputError
                                                    message={errors.unit_id}
                                                />
                                                    </div>
                                                </div>

                                                <div className="space-y-1">
                                        <Label className="text-xs font-medium">
                                            Harga Pokok Acuan (Rp)
                                        </Label>
                                        <Input
                                            name="cost_price"
                                            type="number"
                                            min="0"
                                            step="1"
                                            defaultValue={
                                                editingItem.cost_price !== null &&
                                                editingItem.cost_price !== undefined
                                                    ? Number(
                                                          editingItem.cost_price,
                                                      )
                                                    : undefined
                                            }
                                            className="h-8.5 font-mono text-xs"
                                        />
                                        <InputError
                                            message={errors.cost_price}
                                        />
                                    </div>

                                                <div className="rounded-lg border border-border/60 bg-muted/30 p-2.5 text-xs text-muted-foreground flex flex-col sm:flex-row sm:items-center justify-between gap-2">
                                        <div>
                                            <span className="font-medium text-foreground">Standar Stok Pusat:</span>{' '}
                                            Minimal Kritis: <strong className="font-mono text-rose-600 dark:text-rose-400">{Number(editingItem.min_stock || 0).toLocaleString('id-ID')}</strong> |{' '}
                                            Target Standar: <strong className="font-mono text-primary">{Number(editingItem.target_stock || 0).toLocaleString('id-ID')}</strong> {editingItem.unit.symbol}
                                        </div>
                                        <Link href="/central/inventory" className="text-primary hover:underline font-medium text-[11px] whitespace-nowrap">
                                            Atur di Inventaris →
                                        </Link>
                                    </div>

                                                <label className="flex items-center gap-2 pt-1 text-xs">
                                                    <Input
                                                        type="hidden"
                                                        name="is_active"
                                                        value="0"
                                                    />
                                                    <Checkbox
                                                name="is_active"
                                                value="1"
                                                defaultChecked={
                                                    editingItem.is_active
                                                }
                                            />
                                                    <span>Item Aktif Digunakan</span>
                                                </label>
                                            </DrawerBody>{detailMode ? <DrawerFooter><Button type="button" variant="outline" onClick={() => setEditingItem(null)}>Tutup</Button><Button type="button" onClick={() => setDetailMode(false)}>Edit Barang</Button>
                                            </DrawerFooter> : (<DrawerFooter>
                                                <Button
                                                type="button"
                                                variant="outline"
                                                size="sm"
                                                className="h-8 text-xs"
                                                onClick={() =>
                                                    setEditingItem(null)
                                                }
                                            >Tutup</Button>
                                                <Button
                                                type="submit"
                                                size="sm"
                                                className="h-8 text-xs font-medium"
                                                disabled={processing}
                                            >
                                                Simpan Perubahan
                                            </Button>
                                            </DrawerFooter>)}
                                        </>
                                    )}
                                </Form>
                            </DrawerContent>
                        </Drawer>
                    </RecordView>
                )}

                {/* Drawer: Delete Item Confirmation */}
                {deletingItem && (
                    <ConfirmationModal
                        busy={isDeleting} open={!!deletingItem}
                        onOpenChange={(open) => {
                            if (!open && !isDeleting) {
                                setDeletingItem(null);
                            }
                        }}
                    >
                        <ConfirmationContent>
                            <ConfirmationHeader>
                                <ConfirmationTitle className="flex items-center gap-2 text-base font-semibold text-destructive">
                                    <Trash2 className="size-4" />
                                    Hapus Item Katalog
                                </ConfirmationTitle>
                                <ConfirmationDescription className="text-xs text-muted-foreground">
                                    Apakah Anda yakin ingin menghapus item ini dari katalog? Tindakan ini tidak dapat dibatalkan.
                                </ConfirmationDescription>
                            </ConfirmationHeader><ConfirmationBody><InputError message={deleteError} />

                            <div className="space-y-1.5 rounded-md border border-border/60 bg-muted/30 p-3 text-xs">
                                <div className="flex justify-between">
                                    <span className="text-muted-foreground">Kode SKU:</span>
                                    <span className="font-mono font-semibold text-foreground">
                                        {deletingItem.sku}
                                    </span>
                                </div>
                                <div className="flex justify-between">
                                    <span className="text-muted-foreground">Nama Item:</span>
                                    <span className="font-semibold text-foreground">
                                        {deletingItem.name}
                                    </span>
                                </div>
                                <div className="flex justify-between">
                                    <span className="text-muted-foreground">Kategori:</span>
                                    <span className="text-foreground">
                                        {deletingItem.category.name}
                                    </span>
                                </div>
                            </div>

                            <p className="text-[11px] text-muted-foreground">
                                * Item yang memiliki histori transaksi (permintaan, pemesanan, atau pergerakan stok) tidak dapat dihapus dan disarankan untuk dinonaktifkan.
                            </p>

                            </ConfirmationBody><ConfirmationFooter className="gap-2 sm:gap-2 pt-2">
                                <Button
                                    type="button"
                                    variant="outline"
                                    size="sm"
                                    className="h-8 text-xs"
                                    disabled={isDeleting}
                                    onClick={() => setDeletingItem(null)}
                                >Tutup</Button>
                                <Button
                                    type="button"
                                    variant="destructive"
                                    size="sm"
                                    className="h-8 text-xs font-medium"
                                    disabled={isDeleting}
                                    onClick={() => {
                                        setDeleteError(''); setIsDeleting(true);
                                        router.delete(
                                            `/central/items/${deletingItem.id}`,
                                            {
                                                preserveScroll: true,
                                                onError: (errors) => setDeleteError(Object.values(errors)[0] || 'Penghapusan gagal.'),
                                                onSuccess: () => setDeletingItem(null),
                                                onFinish: () => setIsDeleting(false),
                                            },
                                        );
                                    }}
                                >
                                    {isDeleting ? 'Menghapus...' : 'Ya, Hapus Item'}
                                </Button>
                            </ConfirmationFooter>
                        </ConfirmationContent>
                    </ConfirmationModal>
                )}

                {deletingCategory && <ConfirmationModal busy={isDeletingCategory} open onOpenChange={(open) => { if (!open) setDeletingCategory(null); }}><ConfirmationContent><ConfirmationHeader><ConfirmationTitle>Hapus Kategori</ConfirmationTitle></ConfirmationHeader><ConfirmationBody><InputError message={deleteError} /><div className="space-y-4 pt-2">
                                    <div className="rounded-md border border-destructive/30 bg-destructive/5 p-3 text-sm">
                                    <p className="font-medium text-foreground">
                                        Hapus kategori {deletingCategory.name}?
                                    </p>
                                    <p className="mt-1 text-xs leading-relaxed text-muted-foreground">
                                        Kategori hanya dapat dihapus jika belum
                                        digunakan oleh item. Tindakan ini tidak
                                        dapat dibatalkan.
                                    </p>
                                </div>
                                    <ConfirmationFooter>
                                        <Button
                                        type="button"
                                        variant="outline"
                                        size="sm"
                                        className="h-8 text-xs"
                                        disabled={isDeletingCategory}
                                        onClick={() =>
                                            setDeletingCategory(null)
                                        }
                                    >Tutup</Button>
                                        <Button
                                        type="button"
                                        variant="destructive"
                                        size="sm"
                                        className="h-8 text-xs"
                                        disabled={isDeletingCategory}
                                        onClick={() => {
                                            setDeleteError(''); setIsDeletingCategory(true);
                                            router.delete(
                                                `/central/item-categories/${deletingCategory.id}`,
                                                {
                                                    preserveScroll: true,
                                                    onSuccess: () =>
                                                        setDeletingCategory(
                                                            null,
                                                        ),
                                                    onError: (errors) => setDeleteError(Object.values(errors)[0] || 'Penghapusan gagal.'),
                                                    onFinish: () =>
                                                        setIsDeletingCategory(
                                                            false,
                                                        ),
                                                },
                                            );
                                        }}
                                    >
                                        {isDeletingCategory
                                            ? 'Menghapus...'
                                            : 'Ya, Hapus Kategori'}
                                    </Button>
                                    </ConfirmationFooter>
                                </div></ConfirmationBody></ConfirmationContent></ConfirmationModal>}
                {/* Drawer: Category Manager */}
                <Drawer
                    open={createCategoryOpen && !deletingCategory}
                    onOpenChange={(open) => {
                        setCreateCategoryOpen(open);
                        if (!open) {
                            setEditingCategory(null);
                            setDeletingCategory(null);
                        }
                    }}
                >
                    <DrawerContent className="sm:max-w-2xl">
                        <DrawerHeader>
                            <DrawerTitle className="text-base font-semibold">
                                {editingCategory
                                        ? `Edit Kategori: ${editingCategory.name}`
                                        : 'Kelola Kategori Item'}
                            </DrawerTitle>
                        </DrawerHeader>
                        <DrawerBody>
                            {editingCategory ? (
                                <Form
                                    action={`/central/item-categories/${editingCategory.id}`}
                                    method="put"
                                    className="space-y-3 pt-2"
                                    onSuccess={() => setEditingCategory(null)}
                                    id="category-form" onStart={() => setCategorySaving(true)} onFinish={() => setCategorySaving(false)}>
                                    {({ errors, processing }) => (
                                        <>
                                            <div className="grid grid-cols-1 gap-3 sm:grid-cols-2">
                                            <div className="space-y-1">
                                                <Label className="text-xs font-medium">
                                                    Nama Kategori *
                                                </Label>
                                                <Input
                                                    name="name"
                                                    defaultValue={
                                                        editingCategory.name
                                                    }
                                                    required
                                                    className="h-8.5 text-xs"
                                                />
                                                <InputError
                                                    message={errors.name}
                                                />
                                            </div>
                                            <div className="space-y-1">
                                                <Label className="text-xs font-medium">
                                                    Kode
                                                </Label>
                                                <Input
                                                    name="code"
                                                    defaultValue={
                                                        editingCategory.code ??
                                                        ''
                                                    }
                                                    placeholder="Opsional"
                                                    className="h-8.5 font-mono text-xs uppercase"
                                                />
                                                <InputError
                                                    message={errors.code}
                                                />
                                            </div>
                                        </div>

                                            <label className="flex items-center gap-2 rounded-md border border-border/50 bg-muted/20 px-3 py-2.5 text-xs">
                                                <Input
                                                    type="hidden"
                                                    name="is_active"
                                                    value="0"
                                                />
                                                <Checkbox
                                                name="is_active"
                                                value="1"
                                                defaultChecked={
                                                    editingCategory.is_active
                                                }
                                            />
                                                <span>Kategori aktif</span>
                                            </label>
                                            <InputError
                                            message={errors.is_active}
                                        />

                                            <div className="flex justify-end gap-2 pt-2">
                                                <Button
                                                type="button"
                                                variant="outline"
                                                size="sm"
                                                className="h-8 text-xs"
                                                onClick={() =>
                                                    setEditingCategory(null)
                                                }
                                            >
                                                Batal
                                            </Button>

                                            </div>
                                        </>
                                    )}
                                </Form>
                            ) : (
                                <div className="space-y-4 pt-2">
                                    <Form
                                        action="/central/item-categories"
                                        method="post"
                                        className="space-y-2.5 rounded-lg border border-border/50 bg-muted/20 p-3"
                                        resetOnSuccess
                                        id="category-form" onStart={() => setCategorySaving(true)} onFinish={() => setCategorySaving(false)}>
                                        {({ errors, processing }) => (
                                            <>
                                                <p className="text-xs font-semibold">
                                                Tambah Kategori Baru
                                            </p>
                                                <div className="grid grid-cols-1 gap-2 sm:grid-cols-2">
                                                <div>
                                                    <Input
                                                        name="name"
                                                        placeholder="Nama Kategori *"
                                                        required
                                                        className="h-8 text-xs"
                                                    />
                                                    <InputError
                                                        message={errors.name}
                                                    />
                                                </div>
                                                <div>
                                                    <Input
                                                        name="code"
                                                        placeholder="Kode (opsional)"
                                                        className="h-8 font-mono text-xs uppercase"
                                                    />
                                                    <InputError
                                                        message={errors.code}
                                                    />
                                                </div>
                                            </div>

                                                <label className="flex items-center gap-2 text-xs">
                                                    <Input
                                                        type="hidden"
                                                        name="is_active"
                                                        value="0"
                                                    />
                                                    <Checkbox
                                                name="is_active"
                                                value="1"
                                                defaultChecked
                                            />
                                                    <span>
                                                    Kategori langsung aktif
                                                </span>
                                                </label>
                                                <InputError
                                            message={errors.is_active}
                                        />


                                            </>
                                        )}
                                    </Form>

                                    <div className="max-h-56 space-y-1.5 overflow-y-auto pr-1">
                                    <Label className="text-xs font-semibold text-muted-foreground uppercase">
                                        Daftar Kategori Saat Ini:
                                    </Label>
                                    {categories.map((category) => (
                                        <div
                                            key={category.id}
                                            className="flex items-center gap-2 rounded-md border border-border/40 p-2 text-xs"
                                        >
                                            <span className="min-w-0 flex-1 truncate font-medium text-foreground">
                                                {category.name}{' '}
                                                {category.code &&
                                                    `(${category.code})`}
                                            </span>
                                            <Badge
                                                variant={
                                                    category.is_active
                                                        ? 'default'
                                                        : 'secondary'
                                                }
                                                className="shrink-0 text-[10px]"
                                            >
                                                {category.is_active
                                                    ? 'Aktif'
                                                    : 'Nonaktif'}
                                            </Badge>
                                            <Button
                                                type="button"
                                                variant="ghost"
                                                size="icon"
                                                className="size-7 shrink-0"
                                                aria-label={`Edit kategori ${category.name}`}
                                                title={`Edit ${category.name}`}
                                                onClick={() =>
                                                    setEditingCategory(category)
                                                }
                                            >
                                                <Pencil className="size-3.5" />
                                            </Button>
                                            <Button
                                                type="button"
                                                variant="ghost"
                                                size="icon"
                                                className="size-7 shrink-0 text-destructive hover:bg-destructive/10 hover:text-destructive"
                                                aria-label={`Hapus kategori ${category.name}`}
                                                title={`Hapus ${category.name}`}
                                                onClick={() =>
                                                    setDeletingCategory(
                                                        category,
                                                    )
                                                }
                                            >
                                                <Trash2 className="size-3.5" />
                                            </Button>
                                        </div>
                                    ))}
                                </div>
                                </div>
                            )}
                        </DrawerBody>
                        <DrawerFooter>
                            <DrawerClose asChild><Button type="button" variant="outline">Tutup</Button>
                            </DrawerClose>{!deletingCategory && <><Button type="button" variant="outline" onClick={() => setEditingCategory(null)} disabled={!editingCategory || categorySaving}>Tambah Baru</Button><Button type="submit" form="category-form" disabled={categorySaving}>{categorySaving ? "Menyimpan..." : editingCategory ? "Simpan Perubahan" : "Simpan Kategori"}</Button></>}</DrawerFooter>
                    </DrawerContent>
                </Drawer>

                {/* Drawer: Unit Manager */}
                <Drawer open={createUnitOpen} onOpenChange={setCreateUnitOpen}>
                    <DrawerContent className="sm:max-w-2xl">
                        <DrawerHeader>
                            <DrawerTitle className="text-base font-semibold">
                                Kelola Satuan Ukur
                            </DrawerTitle>
                        </DrawerHeader>
                        <DrawerBody><div className="space-y-4 pt-2">
                            <Form
                                action="/central/units"
                                method="post"
                                className="space-y-2.5 rounded-lg border border-border/50 bg-muted/20 p-3"
                                resetOnSuccess
                                id="unit-form" onStart={() => setUnitSaving(true)} onFinish={() => setUnitSaving(false)}>
                                {({ errors, processing }) => (
                                    <>
                                        <p className="text-xs font-semibold">
                                            Tambah Satuan Baru
                                        </p>
                                        <div className="grid grid-cols-1 gap-2 sm:grid-cols-2">
                                            <div>
                                                <Input
                                                    name="name"
                                                    placeholder="Nama Satuan *"
                                                    required
                                                    className="h-8 text-xs"
                                                />
                                                <InputError
                                                    message={errors.name}
                                                />
                                            </div>
                                            <div>
                                                <Input
                                                    name="symbol"
                                                    placeholder="Simbol (pcs/gr/kt) *"
                                                    required
                                                    className="h-8 text-xs"
                                                />
                                                <InputError
                                                    message={errors.symbol}
                                                />
                                            </div>
                                        </div>

                                        <label className="flex items-center gap-2 text-xs">
                                            <Input
                                                type="hidden"
                                                name="is_active"
                                                value="0"
                                            />
                                            <Checkbox
                                                name="is_active"
                                                value="1"
                                                defaultChecked
                                            />
                                            <span>Satuan langsung aktif</span>
                                        </label>
                                        <InputError
                                            message={errors.is_active}
                                        />


                                    </>
                                )}
                            </Form>

                            <div className="max-h-56 space-y-1.5 overflow-y-auto pr-1">
                                <Label className="text-xs font-semibold text-muted-foreground uppercase">
                                    Daftar Satuan Saat Ini:
                                </Label>
                                {units.map((u) => (
                                    <div
                                        key={u.id}
                                        className="flex items-center justify-between rounded-md border border-border/40 p-2 text-xs"
                                    >
                                        <span className="font-medium text-foreground">
                                            {u.name} ({u.symbol})
                                        </span>
                                        <Badge
                                            variant={
                                                u.is_active
                                                    ? 'default'
                                                    : 'secondary'
                                            }
                                            className="text-[10px]"
                                        >
                                            {u.is_active ? 'Aktif' : 'Nonaktif'}
                                        </Badge>
                                    </div>
                                ))}
                            </div>
                        </div>
                        </DrawerBody>
                        <DrawerFooter>
                            <DrawerClose asChild><Button type="button" variant="outline">Tutup</Button>
                            </DrawerClose><Button type="submit" form="unit-form" disabled={unitSaving}>{unitSaving ? "Menyimpan..." : "Simpan Satuan"}</Button>
                        </DrawerFooter>
                    </DrawerContent>
                </Drawer>
            </main>
        </>
    );
}

ItemIndex.layout = {
    breadcrumbs: [
        { title: 'Portal Pusat', href: '/central/dashboard' },
        { title: 'Barang', href: '/central/items' },
    ],
};
