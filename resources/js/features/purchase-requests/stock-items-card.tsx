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
    return (
        <Card className="border-border/70 shadow-2xs">
            <CardHeader className="border-b border-border/40 px-5 py-3.5">
                <div className="flex flex-col gap-3 sm:flex-row sm:items-center sm:justify-between">
                    <div className="flex items-center gap-2">
                        <Package className="size-4 text-amber-600 dark:text-amber-400" />
                        <CardTitle className="text-sm font-semibold">
                            Item Stok Reguler
                        </CardTitle>
                        {stockLines.length > 0 && (
                            <span className="rounded-full bg-muted px-2 py-0.5 text-[11px] font-medium text-muted-foreground">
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
                        className="h-8 gap-1 text-xs font-medium"
                    >
                        <Plus className="size-3.5" />
                        Tambah Item
                    </Button>)}
                </div>
                <p className="text-xs text-muted-foreground">
                    Stok tersedia sudah dikurangi permintaan aktif.
                </p>
            </CardHeader>

            <CardContent className="space-y-3 p-5">
                {stockLines.length === 0 ? (
                    <div className="flex items-center justify-center rounded-lg border border-dashed border-border/70 py-7 text-center text-xs text-muted-foreground">
                        {readOnly ? 'Tidak ada item stok reguler.' : 'Belum ada item reguler.'}
                    </div>
                ) : (
                    <div className="space-y-2.5">
                        {stockLines.map((line, index) => {
                            const selectedItem = items.find((item) => String(item.id) === line.item_id);
                            const available = selectedItem?.central_stock ?? 0;
                            return (
                                <div
                                    key={line.key}
                                    className="group flex flex-col gap-2 rounded-lg border border-border/70 bg-muted/20 p-2.5 transition-colors hover:border-border sm:flex-row sm:items-center sm:gap-3"
                                >
                                    <span className="flex size-6 shrink-0 items-center justify-center rounded bg-muted text-[11px] font-semibold text-muted-foreground">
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
                                            items={items}
                                            error={errors[`stock_items.${index}.item_id`]}
                                            required
                                            placeholder="Pilih barang dari katalog..."
                                        />)}
                                    </div>

                                    <div className="w-full shrink-0 sm:w-36">
                                        <p className="mb-1 text-xs text-muted-foreground">Jumlah Diminta</p>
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
                                            )
                                            }
                                            onChange={(e) =>
                                                updateStock(
                                                    line.key,
                                                    'requested_quantity',
                                                    e.target
                                                        .value,
                                                )
                                            }
                                            placeholder={line.item_id && available <= 0 ? 'Stok kosong' : 'Jumlah'}
                                            required
                                        />
                                        <InputError message={errors[`stock_items.${index}.requested_quantity`]} />
                                    </div>

                                    {!readOnly && (<Button
                                        type="button"
                                        variant="ghost"
                                        size="icon"
                                        className="size-8 shrink-0 self-end text-muted-foreground hover:bg-rose-500/10 hover:text-rose-600 sm:self-center dark:hover:text-rose-400"
                                        onClick={() =>
                                            setStockLines(
                                                (lines) =>
                                                    lines.filter(
                                                        (
                                                            value,
                                                        ) =>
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
