import { RecordDateInput as DateInput, RecordInput as Input, RecordSelect, useRecordReadOnly } from '@/components/common/record-fields';
import { Image as ImageIcon, Plus, Sparkles, Trash2 } from 'lucide-react';
import type { Dispatch, SetStateAction } from 'react';

import InputError from '@/components/input-error';
import { Button } from '@/components/ui/button';
import { Card, CardContent, CardHeader, CardTitle } from '@/components/ui/card';
import { Label } from '@/components/ui/label';
import type { SpecialLine, SpecialTextField, Unit } from './types';


type Props = {
    specialLines: SpecialLine[];
    units: Unit[];
    errors: Record<string, string>;
    setSpecialLines: Dispatch<SetStateAction<SpecialLine[]>>;
    updateSpecial: (key: number, field: SpecialTextField, value: string) => void;
    previewSampleImage: (key: number, file?: File) => void;
    createKey: () => number;
};

export function SpecialItemsCard({ specialLines, units, errors, setSpecialLines, updateSpecial, previewSampleImage, createKey }: Props) {
    const readOnly = useRecordReadOnly();
    return (
        <Card className="border-border/70 shadow-2xs">
            <CardHeader className="border-b border-border/40 px-5 py-3.5">
                <div className="flex items-center justify-between">
                    <div className="flex items-center gap-2">
                        <Sparkles className="size-4 text-sky-600 dark:text-sky-400" />
                        <CardTitle className="text-sm font-semibold">
                            Permintaan Khusus (Non-Katalog /
                            Custom)
                        </CardTitle>
                        {specialLines.length > 0 && (
                            <span className="rounded-full bg-muted px-2 py-0.5 text-[11px] font-medium text-muted-foreground">
                                {specialLines.length} item
                            </span>
                        )}
                    </div>

                    {!readOnly && (<Button
                        type="button"
                        variant="outline"
                        size="sm"
                        onClick={() =>
                            setSpecialLines((lines) => [
                                ...lines,
                                {
                                    key: createKey(),
                                    existing_item_id: null,
                                    name: '',
                                    description: '',
                                    sample_image_url: null,
                                    unit_id: '',
                                    requested_quantity: '',
                                    required_date: '',
                                    reason: '',
                                },
                            ])
                        }
                        className="h-8 gap-1 text-xs font-medium"
                    >
                        <Plus className="size-3.5" />
                        Tambah Khusus
                    </Button>)}
                </div>
            </CardHeader>

            <CardContent className="space-y-3 p-5">
                {specialLines.length === 0 ? (
                    <div className="flex items-center justify-center rounded-lg border border-dashed border-border/70 py-7 text-center text-xs text-muted-foreground">
                        Tidak ada permintaan barang khusus.
                        Klik &quot;Tambah Kebutuhan
                        Khusus&quot; jika diperlukan.
                    </div>
                ) : (
                    <div className="space-y-3">
                        {specialLines.map((line, index) => (
                            <div
                                key={line.key}
                                className="rounded-lg border border-border/70 bg-muted/20 p-3.5 transition-colors hover:border-border"
                            >
                                {line.existing_item_id !==
                                    null && (
                                        <Input
                                            type="hidden"
                                            name={`special_items[${index}][existing_item_id]`}
                                            value={
                                                line.existing_item_id
                                            }
                                        />
                                    )}
                                <div className="mb-2.5 flex items-center justify-between border-b border-border/40 pb-2">
                                    <span className="text-xs font-semibold text-foreground">
                                        Item Khusus #
                                        {index + 1}
                                    </span>
                                    {!readOnly && (<Button
                                        type="button"
                                        variant="ghost"
                                        size="sm"
                                        className="h-7 px-2 text-xs text-muted-foreground hover:bg-rose-500/10 hover:text-rose-600 dark:hover:text-rose-400"
                                        onClick={() =>
                                            setSpecialLines(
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
                                    >
                                        <Trash2 className="mr-1 size-3.5" />{' '}
                                        Hapus
                                    </Button>)}
                                </div>

                                <div className="grid gap-2.5 sm:grid-cols-2 lg:grid-cols-4">
                                    <div className="space-y-1">
                                        <Label className="text-xs font-medium text-foreground">
                                            Nama Barang *
                                        </Label>
                                        <Input
                                            name={`special_items[${index}][name]`}
                                            value={
                                                line.name
                                            }
                                            onChange={(e) =>
                                                updateSpecial(
                                                    line.key,
                                                    'name',
                                                    e.target
                                                        .value,
                                                )
                                            }
                                            placeholder="Nama spesifik barang"
                                            className="h-9 text-xs"
                                            required
                                        />
                                    </div>

                                    <div className="space-y-1">
                                        <Label className="text-xs font-medium text-foreground">
                                            Deskripsi /
                                            Spesifikasi
                                        </Label>
                                        <Input
                                            name={`special_items[${index}][description]`}
                                            value={
                                                line.description
                                            }
                                            onChange={(e) =>
                                                updateSpecial(
                                                    line.key,
                                                    'description',
                                                    e.target
                                                        .value,
                                                )
                                            }
                                            placeholder="Ukuran, tipe, merek"
                                            className="h-9 text-xs"
                                        />
                                    </div>

                                    <div className="space-y-1">
                                        <Label className="text-xs font-medium text-foreground">
                                            Satuan Ukur *
                                        </Label>
                                        <RecordSelect
                                            name={`special_items[${index}][unit_id]`}
                                            value={
                                                line.unit_id
                                            }
                                            onChange={(e) =>
                                                updateSpecial(
                                                    line.key,
                                                    'unit_id',
                                                    e.target
                                                        .value,
                                                )
                                            }
                                            className="form-select-custom h-9 w-full rounded-md border border-input bg-background px-3 text-xs"
                                            required
                                        >
                                            <option value="">
                                                Pilih Satuan
                                            </option>
                                            {units.map(
                                                (unit) => (
                                                    <option
                                                        key={
                                                            unit.id
                                                        }
                                                        value={
                                                            unit.id
                                                        }
                                                    >
                                                        {
                                                            unit.name
                                                        }{' '}
                                                        (
                                                        {
                                                            unit.symbol
                                                        }
                                                        )
                                                    </option>
                                                ),
                                            )}
                                        </RecordSelect>
                                    </div>

                                    <div className="space-y-1">
                                        <Label className="text-xs font-medium text-foreground">
                                            Jumlah Diminta *
                                        </Label>
                                        <Input
                                            name={`special_items[${index}][requested_quantity]`}
                                            type="number"
                                            min="1"
                                            step="1"
                                            value={
                                                line.requested_quantity
                                            }
                                            onChange={(e) =>
                                                updateSpecial(
                                                    line.key,
                                                    'requested_quantity',
                                                    e.target
                                                        .value,
                                                )
                                            }
                                            placeholder="0"
                                            className="h-9 text-xs font-medium tabular-nums"
                                            required
                                        />
                                    </div>

                                    <div className="space-y-1">
                                        <Label className="text-xs font-medium text-foreground">
                                            Tanggal
                                            Dibutuhkan
                                        </Label>
                                        <DateInput
                                            name={`special_items[${index}][required_date]`}
                                            value={
                                                line.required_date
                                            }
                                            onChange={(value) =>
                                                updateSpecial(
                                                    line.key,
                                                    'required_date',
                                                    value,
                                                )
                                            }
                                            className="h-9 text-xs"
                                        />
                                    </div>

                                    <div className="space-y-1 lg:col-span-3">
                                        <Label className="text-xs font-medium text-foreground">
                                            Alasan Kebutuhan
                                            *
                                        </Label>
                                        <Input
                                            name={`special_items[${index}][reason]`}
                                            value={
                                                line.reason
                                            }
                                            onChange={(e) =>
                                                updateSpecial(
                                                    line.key,
                                                    'reason',
                                                    e.target
                                                        .value,
                                                )
                                            }
                                            placeholder="Alasan pengajuan (misal: display rusak, perlengkapan event)"
                                            className="h-9 text-xs"
                                            required
                                        />
                                    </div>
                                </div>

                                <div className="mt-3 grid gap-3 rounded-lg border border-dashed border-border/70 bg-background/60 p-3 sm:grid-cols-[7rem_1fr] sm:items-center">
                                    <div className="flex aspect-square w-28 items-center justify-center overflow-hidden rounded-lg border border-border/70 bg-muted/40">
                                        {line.sample_image_url ? (
                                            <img
                                                src={
                                                    line.sample_image_url
                                                }
                                                alt={`Foto sampel ${line.name || `item khusus ${index + 1}`}`}
                                                className="size-full object-cover"
                                            />
                                        ) : (
                                            <ImageIcon className="size-7 text-muted-foreground/60" />
                                        )}
                                    </div>
                                    <div className="space-y-2">
                                        <div>
                                            <Label
                                                htmlFor={`sample-image-${line.key}`}
                                                className="text-xs font-medium text-foreground"
                                            >
                                                Foto Sampel
                                                (Opsional)
                                            </Label>
                                            <p className="text-xs text-muted-foreground">JPG, PNG, atau WebP · Maksimal 5 MB</p>
                                        </div>
                                        <Input
                                            id={`sample-image-${line.key}`}
                                            name={`special_items[${index}][sample_image]`}
                                            type="file"
                                            accept="image/jpeg,image/png,image/webp"
                                            className="h-9 cursor-pointer text-xs file:mr-3 file:font-medium"
                                            onChange={(
                                                event,
                                            ) =>
                                                previewSampleImage(
                                                    line.key,
                                                    event
                                                        .target
                                                        .files?.[0],
                                                )
                                            }
                                        />
                                        <InputError
                                            message={
                                                errors[
                                                `special_items.${index}.sample_image`
                                                ]
                                            }
                                        />
                                    </div>
                                </div>
                            </div>
                        ))}
                    </div>
                )}

                <InputError
                    message={
                        errors.special_items || errors.items
                    }
                />
            </CardContent>
        </Card>
    );
}
