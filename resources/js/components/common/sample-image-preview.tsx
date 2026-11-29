import { Button } from '@/components/ui/button';
import { DrawerBody, DrawerFooter, DrawerClose } from './drawer';
import { Expand } from 'lucide-react';
import {
    Drawer,
    DrawerContent,
    DrawerDescription,
    DrawerHeader,
    DrawerTitle,
    DrawerTrigger,
} from '@/components/common/drawer';

type SampleImagePreviewProps = {
    src: string;
    itemName: string;
    className?: string;
};

export function SampleImagePreview({
    src,
    itemName,
    className = '',
}: SampleImagePreviewProps) {
    const alt = `Foto sampel ${itemName}`;

    return (
        <Drawer>
            <DrawerTrigger asChild>
                <button
                    type="button"
                    className={`group relative block size-28 shrink-0 overflow-hidden rounded-lg border border-border/70 bg-muted/30 text-left focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-2 focus-visible:outline-none ${className}`}
                    aria-label={`Lihat preview foto sampel ${itemName}`}
                >
                    <img
                        src={src}
                        alt={alt}
                        className="size-full object-cover transition-transform duration-200 group-hover:scale-105"
                    />
                    <span className="absolute inset-x-0 bottom-0 flex items-center justify-center gap-1 bg-black/65 px-2 py-1 text-[10px] font-medium text-white">
                        <Expand className="size-3" />
                        Lihat foto
                    </span>
                </button>
            </DrawerTrigger>
            <DrawerContent className="sm:max-w-4xl">
                <DrawerHeader>
                    <DrawerTitle className="text-base">
                        Foto Sampel — {itemName}
                    </DrawerTitle>

                </DrawerHeader>
                <DrawerBody><div className="flex min-h-0 items-center justify-center overflow-hidden rounded-lg bg-muted/30 p-2">
                    <img
                        src={src}
                        alt={alt}
                        className="max-h-[72vh] max-w-full object-contain"
                    />
                </div></DrawerBody>
                <DrawerFooter><DrawerClose asChild><Button type="button" variant="outline">Tutup</Button></DrawerClose></DrawerFooter>
            </DrawerContent>
        </Drawer>
    );
}
