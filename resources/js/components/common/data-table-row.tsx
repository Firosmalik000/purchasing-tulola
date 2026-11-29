import { TableRow } from '@/components/ui/table';
import { useState, type ComponentProps, type MouseEvent, type KeyboardEvent } from 'react';
import { Button } from '@/components/ui/button';
import { cn } from '@/lib/utils';
import { Drawer, DrawerBody, DrawerClose, DrawerContent, DrawerFooter, DrawerHeader, DrawerTitle } from './drawer';

const controls = 'a,button,input,select,textarea,label,summary,[role="button"],[role="checkbox"],[role="menuitem"],[contenteditable="true"],[data-row-action]';

export function isRowActionTarget(target: EventTarget | null, row: EventTarget | null) {
    return target instanceof Element && target !== row && Boolean(target.closest(controls));
}

type DetailField = { label: string; value: string };
type Props = ComponentProps<'tr'> & { detailTitle?: string } & (
    { onOpen: () => void; detailFields?: never } |
    { onOpen?: never; detailFields: DetailField[] }
);

/** Native table semantics, keyboard access, and isolated controls inside each row. */
export function DataTableRow({ onOpen, detailFields, detailTitle = 'Detail Data', className, children, ...props }: Props) {
    const [detailOpen, setDetailOpen] = useState(false);
    function open() {
        if (onOpen) { onOpen(); return; }
        setDetailOpen(true);
    }
    function click(event: MouseEvent<HTMLTableRowElement>) {
        props.onClick?.(event);
        if (event.defaultPrevented || isRowActionTarget(event.target, event.currentTarget)) return;
        if (window.getSelection()?.toString()) return;
        open();
    }
    function keyDown(event: KeyboardEvent<HTMLTableRowElement>) {
        props.onKeyDown?.(event);
        if (event.defaultPrevented || event.target !== event.currentTarget || !['Enter', ' '].includes(event.key)) return;
        event.preventDefault();
        open();
    }
    return <>
        <TableRow {...props} tabIndex={0} onClick={click} onKeyDown={keyDown}
            className={cn('cursor-pointer transition-colors hover:bg-muted/30 focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-inset focus-visible:ring-ring', className)}>{children}</TableRow>
        {!onOpen && <Drawer open={detailOpen} onOpenChange={setDetailOpen}>
            <DrawerContent><DrawerHeader><DrawerTitle>{detailTitle}</DrawerTitle></DrawerHeader>
                <DrawerBody><dl className="space-y-4">{detailFields?.map((field, index) => <div key={index} className="space-y-1 border-b border-border pb-4"><dt className="text-xs text-muted-foreground">{field.label}</dt><dd className="whitespace-pre-wrap break-words text-sm font-medium">{field.value}</dd></div>)}</dl></DrawerBody>
                <DrawerFooter><DrawerClose asChild><Button type="button" variant="outline">Tutup</Button></DrawerClose></DrawerFooter>
            </DrawerContent>
        </Drawer>}
    </>;
}
