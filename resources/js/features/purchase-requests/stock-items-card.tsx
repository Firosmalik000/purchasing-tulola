import { FieldValue, RecordInput as Input, useRecordReadOnly } from '@/components/common/record-fields';
import InputError from '@/components/input-error';
import { CatalogItemSelect } from '@/components/store/catalog-item-select';
import { Button } from '@/components/ui/button';
import { Card, CardContent, CardHeader, CardTitle } from '@/components/ui/card';
import { stockRequestQuantity } from '@/lib/stock-request-quantity';
import { Package, Plus, Trash2 } from 'lucide-react';
import type { Dispatch, SetStateAction } from 'react';
import type { Item, StockLine } from './types';


type Props = {
    stockLines: StockLine[];
    items: Item[];
    errors: Record<string, string>;
    setStockLines: Dispatch<SetStateAction<StockLine[]>>;
    updateStock: (key: number, field: keyof Omit<StockLine, 'key'>, value: string) => void;
    createKey: () => number;
};

export function StockItemsCard({ stockLines, items, errors, setStockLines, updateStock, createKey }: Props) {
    const readOnly = useRecordReadOnly();
    const requestedByItem = new Map<string, number>();
    for (const row of stockLines) {
        if (!row.item_id) continue;
        const qty = Number.parseInt(row.requested_quantity, 10);
        if (Number.isFinite(qty) && qty > 0) {
            requestedByItem.set(row.item_id, (requestedByItem.get(row.item_id) ?? 0) + qty);
        }
    }
    const previewItems = items.map((item) => {
        if (typeof item.central_stock !== 'number') return item;
        const used = requestedByItem.get(String(item.id)) ?? 0;
        return { ...item, central_stock: Math.max(0, item.central_stock - used) };
    });
    return (
        <Card className="gap-0 border-border/70 py-0 shadow-2xs">
            <CardHeader className="border-b border-border/40 px-4 py-2.5">
                <div className="flex items-center justify-between gap-2">
                    <div className="flex items-center gap-2">
                        <Package className="size-3.5 text-amber-600 dark:text-amber-400" />
                        <CardTitle className="text-xs font-semibold">
                            Item Stok Reguler
                        </CardTitle>
                        {stockLines.length > 0 && (
                            <span className="rounded-full bg-muted px-2 py-0.5 text-[10px] font-medium text-muted-foreground tabular-nums">
                                {stockLines.length} item
                            </span>
                        )}
                    </div>

                    {!readOnly && (<Button
                        type="button"
                        variant="outline"
                        size="sm"
                        onClick={() =>
                            setStockLines((lines) => [
                                ...lines,
                                {
                                    key: createKey(),
                                    item_id: '',
                                    requested_quantity: '',
                                },
                            ])
                        }
                        className="h-7.5 gap-1 px-2.5 text-xs font-medium"
                    >
                        <Plus className="size-3.5" />
                        Tambah Item
                    </Button>)}
                </div>
                {!readOnly && <p className="mt-1 text-[11px] text-muted-foreground">Jumlah tersedia sudah memperhitungkan permintaan dan pesanan aktif.</p>}
            </CardHeader>

            <CardContent className="space-y-2.5 p-3.5">
                {stockLines.length === 0 ? (
                    <div className="flex items-center justify-center rounded-lg border border-dashed border-border/70 py-4 text-center text-xs text-muted-foreground">
                        {readOnly ? 'Tidak ada item stok reguler.' : 'Belum ada item reguler.'}
                    </div>
                ) : (
                    <div className="space-y-2">
                        {!readOnly && (
                            <div className="hidden items-center gap-3 px-2.5 text-[11px] font-medium text-muted-foreground sm:flex">
                                <span className="w-6 shrink-0 text-center">#</span>
                                <span className="min-w-0 flex-1">Barang</span>
                                <span className="w-32 shrink-0 text-right">Qty Diminta</span>
                                <span className="w-8 shrink-0" />
                            </div>
                        )}
                        {stockLines.map((line, index) => {
                            const selectedItem = items.find((item) => String(item.id) === line.item_id);
                            const currentQty = Number.parseInt(line.requested_quantity, 10);
                            const otherUsed = line.item_id
                                ? Math.max(0, (requestedByItem.get(line.item_id) ?? 0) - (Number.isFinite(currentQty) && currentQty > 0 ? currentQty : 0))
                                : 0;
                            const available = Math.max(0, (selectedItem?.central_stock ?? 0) - otherUsed);
                            return (
                                <div
                                    key={line.key}
                                    className="group flex flex-col gap-2 rounded-lg border border-border/70 bg-muted/20 p-2 transition-colors hover:border-border sm:flex-row sm:items-start sm:gap-3 sm:px-2.5"
                                >
                                    <span className="mt-1.5 flex size-6 shrink-0 items-center justify-center rounded bg-muted text-[11px] font-semibold text-muted-foreground">
                                        {index + 1}
                                    </span>

                                    <div className="min-w-0 flex-1">
                                        {readOnly ? <><FieldValue>{selectedItem?.name}</FieldValue><p className="font-mono text-xs text-muted-foreground">{selectedItem?.sku} · {selectedItem?.unit?.symbol}</p></> : (<CatalogItemSelect
                                            name={`stock_items[${index}][item_id]`}
                                            value={line.item_id}
                                            onChange={(
                                                itemId,
                                            ) =>
                                                updateStock(
                                                    line.key,
                                                    'item_id',
                                                    itemId,
                                                )
                                            }
                                            items={previewItems}
                                            error={errors[`stock_items.${index}.item_id`]}
                                            required
                                            placeholder="Pilih barang dari katalog..."
                                        />)}
                                    </div>

                                    <div className="w-full shrink-0 sm:w-32">
                                        <p className="mb-1 text-[11px] text-muted-foreground sm:hidden">Tersedia untuk Diajukan</p>
                                        <div className="flex items-center gap-1.5">
                                            <Input
                                                name={`stock_items[${index}][requested_quantity]`}
                                                type="number"
                                                min="1"
                                                max={available}
                                                readOnly={!line.item_id || available <= 0}
                                                aria-label={`Jumlah diminta item ${index + 1}`}
                                                aria-invalid={Boolean(errors[`stock_items.${index}.requested_quantity`])}
                                                step="1"
                                                className="h-9 text-right text-xs font-medium tabular-nums"
                                                value={readOnly ? line.requested_quantity : stockRequestQuantity(
                                                    line.requested_quantity,
                                                    available,
                                                )}
                                                onChange={(e) =>
                                                    updateStock(
                                                        line.key,
                                                        'requested_quantity',
                                                        e.target.value,
                                                    )
                                                }
                                                placeholder={line.item_id && available <= 0 ? 'Tidak tersedia' : 'Jumlah'}
                                                required
                                            />
                                            {selectedItem?.unit?.symbol && (
                                                <span className="shrink-0 font-mono text-[11px] text-muted-foreground">
                                                    {selectedItem.unit.symbol}
                                                </span>
                                            )}
                                        </div>
                                        <InputError message={errors[`stock_items.${index}.requested_quantity`]} />
                                    </div>

                                    {!readOnly && (<Button
                                        type="button"
                                        variant="ghost"
                                        size="icon"
                                        className="mt-0.5 size-8 shrink-0 self-end text-muted-foreground hover:bg-rose-500/10 hover:text-rose-600 sm:self-start dark:hover:text-rose-400"
                                        onClick={() =>
                                            setStockLines(
                                                (lines) =>
                                                    lines.filter(
                                                        (value) =>
                                                            value.key !==
                                                            line.key,
                                                    ),
                                            )
                                        }
                                        aria-label="Hapus item"
                                    >
                                        <Trash2 className="size-4" />
                                    </Button>)}
                                </div>
                            );
                        })}
                    </div>
                )}

                <InputError
                    message={
                        errors.stock_items || errors.items
                    }
                />
            </CardContent>
        </Card>
    );
}
