import { cn } from '@/lib/utils';
import * as DialogPrimitive from '@radix-ui/react-dialog';
import { X } from 'lucide-react';
import { Children, type ComponentProps } from 'react';

export const Drawer = DialogPrimitive.Root;
export const DrawerTrigger = DialogPrimitive.Trigger;
export const DrawerClose = DialogPrimitive.Close;
export const DrawerTitle = DialogPrimitive.Title;
export const DrawerDescription = DialogPrimitive.Description;

export function DrawerContent({ className, children, ...props }: ComponentProps<typeof DialogPrimitive.Content>) {
    return (
        <DialogPrimitive.Portal>
            <DialogPrimitive.Overlay className="fixed inset-0 z-50 bg-black/50 data-[state=open]:animate-in data-[state=closed]:animate-out data-[state=open]:fade-in-0 data-[state=closed]:fade-out-0 motion-reduce:animate-none" />
            <DialogPrimitive.Content
                data-slot="drawer-content"
                aria-describedby={undefined}
                className={cn('fixed inset-y-0 right-0 z-50 flex h-dvh w-full flex-col overflow-hidden border-l border-border bg-background shadow-2xl duration-200 data-[state=open]:animate-in data-[state=closed]:animate-out data-[state=open]:slide-in-from-right data-[state=closed]:slide-out-to-right motion-reduce:animate-none sm:max-w-xl', className)}
                {...props}
            >
                {children}
                <DialogPrimitive.Close aria-label="Tutup drawer" className="absolute right-4 top-4 rounded-md p-1.5 text-muted-foreground hover:bg-muted hover:text-foreground focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring">
                    <X className="size-4" />
                </DialogPrimitive.Close>
            </DialogPrimitive.Content>
        </DialogPrimitive.Portal>
    );
}

export function DrawerHeader({ className, ...props }: ComponentProps<'div'>) {
    return <div data-slot="drawer-header" className={cn('shrink-0 space-y-1 border-b border-border bg-muted/20 px-6 py-5 pr-14 text-left [&_h2]:text-lg [&_h2]:font-semibold [&_h2]:tracking-tight', className)} {...props} />;
}

export function DrawerBody({ className, ...props }: ComponentProps<'div'>) {
    return <div data-slot="drawer-body" className={cn('min-h-0 flex-1 space-y-4 overflow-y-auto overscroll-contain p-4 md:p-5', className)} {...props} />;
}

export function DrawerFooter({ className, children, ...props }: ComponentProps<'div'>) {
    // Keep fragment boundaries so changing actions cannot reuse a clicked button as submit.
    const [dismiss, ...actions] = Children.toArray(children);
    return (
        <div
            data-slot="drawer-footer"
            className={cn('flex shrink-0 flex-wrap items-center justify-between gap-2 border-t border-border bg-muted/20 px-5 py-4 md:px-6 [&_button]:max-w-full [&_button]:min-h-9 [&_button]:h-auto [&_button]:whitespace-normal [&_a[data-slot=button]]:max-w-full [&_a[data-slot=button]]:min-h-9 [&_a[data-slot=button]]:h-auto [&_a[data-slot=button]]:whitespace-normal', className)}
            {...props}
        >
            {dismiss}
            {actions.length > 0 && (
                <div data-slot="drawer-actions" className="ml-auto flex max-w-full flex-wrap items-center justify-end gap-2 [&>*]:max-w-full">
                    {actions}
                </div>
            )}
        </div>
    );
}
