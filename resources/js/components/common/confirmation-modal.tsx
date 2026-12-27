import * as DialogPrimitive from '@radix-ui/react-dialog';
import { Children, createContext, useContext, useState, type ComponentProps, type ReactNode } from 'react';
import { router } from '@inertiajs/react';
import { Button } from '@/components/ui/button';
import { cn } from '@/lib/utils';

const BusyContext = createContext(false);
export function ConfirmationModal({ busy = false, onOpenChange, ...props }: ComponentProps<typeof DialogPrimitive.Root> & { busy?: boolean }) {
    return <BusyContext.Provider value={busy}><DialogPrimitive.Root {...props} onOpenChange={(open) => { if (!busy) onOpenChange?.(open); }} /></BusyContext.Provider>;
}
export const ConfirmationTrigger = DialogPrimitive.Trigger;
export const ConfirmationClose = DialogPrimitive.Close;
export const ConfirmationTitle = DialogPrimitive.Title;
export const ConfirmationDescription = DialogPrimitive.Description;
export function ConfirmationContent({ className, children, ...props }: ComponentProps<typeof DialogPrimitive.Content>) {
    const busy = useContext(BusyContext);
    return <DialogPrimitive.Portal>
        <DialogPrimitive.Overlay className="fixed inset-0 z-[60] bg-black/50" />
        <DialogPrimitive.Content data-slot="confirmation-modal" aria-describedby={undefined}
            className={cn('fixed left-1/2 top-1/2 z-[60] flex max-h-[calc(100dvh-2rem)] w-[calc(100%-2rem)] max-w-md -translate-x-1/2 -translate-y-1/2 flex-col overflow-hidden rounded-xl border border-border bg-background shadow-xl', className)}
            onEscapeKeyDown={(event) => { if (busy) event.preventDefault(); }}
            onPointerDownOutside={(event) => { if (busy) event.preventDefault(); }} {...props}>
            {children}
        </DialogPrimitive.Content>
    </DialogPrimitive.Portal>;
}
export function ConfirmationHeader({ className, ...props }: ComponentProps<'div'>) {
    return <div className={cn('shrink-0 space-y-1.5 border-b border-border px-4 py-3 text-left [&_h2]:text-base [&_h2]:font-semibold [&_p]:text-sm [&_p]:text-muted-foreground', className)} {...props} />;
}
export function ConfirmationBody({ className, ...props }: ComponentProps<'div'>) {
    return <div className={cn('min-h-0 space-y-3 overflow-y-auto p-4 text-sm', className)} {...props} />;
}
export function ConfirmationFooter({ className, children, ...props }: ComponentProps<'div'>) {
    const busy = useContext(BusyContext);
    const [cancel, ...actions] = Children.toArray(children);
    return <div className={cn('shrink-0 border-t border-border p-4', className)} {...props}>
        <fieldset disabled={busy} className="flex min-w-0 flex-wrap items-center justify-between gap-2 [&_button]:h-auto [&_button]:min-h-9 [&_button]:max-w-full [&_button]:whitespace-normal">
            {cancel}<div className="ml-auto flex max-w-full flex-wrap justify-end gap-2">{actions}</div>
        </fieldset>
    </div>;
}

type ConfirmationRequest = { title: string; description: string; url: string; method: 'delete' | 'post'; confirmLabel?: string; destructive?: boolean };
const ConfirmationContext = createContext<(request: ConfirmationRequest) => void>(() => {});
export function useConfirmation() { return useContext(ConfirmationContext); }
export function ConfirmationProvider({ children }: { children: ReactNode }) {
    const [request, setRequest] = useState<ConfirmationRequest | null>(null);
    const [busy, setBusy] = useState(false);
    const [error, setError] = useState('');
    function submit() {
        if (!request || busy) return;
        setBusy(true); setError('');
        const options = { preserveScroll: true, onSuccess: () => setRequest(null), onError: (errors: Record<string, string>) => setError(Object.values(errors)[0] || 'Tindakan gagal. Silakan coba kembali.'), onFinish: () => setBusy(false) };
        if (request.method === 'delete') router.delete(request.url, options);
        else router.post(request.url, {}, options);
    }
    return <ConfirmationContext.Provider value={(value) => { if (!busy) { setError(''); setRequest(value); } }}>
        {children}
        <ConfirmationModal open={request !== null} onOpenChange={(open) => { if (!open) setRequest(null); }} busy={busy}>
            <ConfirmationContent>
                <ConfirmationHeader><ConfirmationTitle>{request?.title}</ConfirmationTitle></ConfirmationHeader>
                <ConfirmationBody><p>{request?.description}</p>{error && <p role="alert" className="text-destructive">{error}</p>}</ConfirmationBody>
                <ConfirmationFooter><Button type="button" variant="outline" onClick={() => setRequest(null)}>Kembali</Button><Button type="button" variant={request?.destructive ? 'destructive' : 'default'} disabled={busy} onClick={submit}>{busy ? 'Memproses...' : request?.confirmLabel || 'Konfirmasi'}</Button></ConfirmationFooter>
            </ConfirmationContent>
        </ConfirmationModal>
    </ConfirmationContext.Provider>;
}


type PromptProps = {
    open: boolean; onOpenChange: (open: boolean) => void; title: string;
    description: ReactNode; busy?: boolean; destructive?: boolean; confirmLabel: string;
    formId?: string; onConfirm?: () => void; error?: string; disabled?: boolean;
};
export function ConfirmationPrompt({ open, onOpenChange, title, description, busy = false, destructive, confirmLabel, formId, onConfirm, error, disabled }: PromptProps) {
    return <ConfirmationModal open={open} onOpenChange={onOpenChange} busy={busy}>
        <ConfirmationContent><ConfirmationHeader><ConfirmationTitle>{title}</ConfirmationTitle></ConfirmationHeader>
            <ConfirmationBody>{description}{error && <p role="alert" className="text-destructive">{error}</p>}</ConfirmationBody>
            <ConfirmationFooter><Button type="button" variant="outline" onClick={() => onOpenChange(false)}>Kembali</Button><Button type={formId ? 'submit' : 'button'} form={formId} onClick={onConfirm} variant={destructive ? 'destructive' : 'default'} disabled={busy || disabled}>{busy ? 'Memproses...' : confirmLabel}</Button></ConfirmationFooter>
        </ConfirmationContent>
    </ConfirmationModal>;
}
