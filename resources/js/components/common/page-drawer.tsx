import { Button } from '@/components/ui/button';
import { router, usePage } from '@inertiajs/react';
import { createContext, useContext, useEffect, useState, type ReactNode } from 'react';
import { Drawer, DrawerBody, DrawerClose, DrawerContent, DrawerFooter, DrawerHeader, DrawerTitle } from './drawer';

const ReturnUrlContext = createContext<string | null>(null);

export function drawerIndexUrl(component: string): string | null {
    const indexes: Record<string, string> = {
        'store/requests/form': '/store/requests',
        'store/requests/show': '/store/requests',
        'central/requests/show': '/central/requests',
        'central/orders/show': '/central/orders',
        'store/incoming/show': '/store/incoming',
    };
    return indexes[component] ?? null;
}

export function isDrawerParent(component: string, url: string): boolean {
    const path = url.split('?')[0];
    if (path === drawerIndexUrl(component)) return true;
    return (component === 'central/requests/show' && path === '/central/bank-requests')
        || (component === 'store/requests/show' && path === '/store/bank-requests');
}

/** Keep the visited list behind the route drawer; direct links still have a close destination. */
export function DrawerPageHost({ children }: { children: ReactNode; }) {
    const page = usePage();
    const indexUrl = drawerIndexUrl(page.component);
    const [background, setBackground] = useState<{ url: string; content: ReactNode; } | null>(null);
    useEffect(() => {
        if (!indexUrl) setBackground({ url: page.url, content: children });
    }, [children, indexUrl, page.url]);
    const matching = background && isDrawerParent(page.component, background.url) ? background : null;
    return (
        <ReturnUrlContext.Provider value={matching?.url ?? null}>
            {indexUrl && <div inert aria-hidden="true">{matching?.content ?? <div className="min-h-dvh bg-muted/20" />}</div>}
            {children}
        </ReturnUrlContext.Provider>
    );
}

export function useDrawerReturnUrl(fallback: string) {
    return useContext(ReturnUrlContext) ?? fallback;
}

export function FormDrawer({ title, returnUrl, embedded = false, children }: {
    title: string; returnUrl: string; embedded?: boolean; children: ReactNode;
}) {
    const destination = useDrawerReturnUrl(returnUrl);
    if (embedded) return <>{children}</>;
    return <Drawer open onOpenChange={(open) => { if (!open) router.get(destination, {}, { preserveScroll: true }); }}>
        <DrawerContent className="sm:max-w-5xl">
            <DrawerHeader>
                <DrawerTitle>{title}</DrawerTitle>
            </DrawerHeader>
            {children}
        </DrawerContent>
    </Drawer>;
}

export function PageDrawer({ title, description, footer, children, returnUrl, footerClassName }: {
    title: string; description?: ReactNode; footer?: ReactNode; children: ReactNode; returnUrl: string; footerClassName?: string;
}) {
    const destination = useDrawerReturnUrl(returnUrl);
    return (
        <Drawer open onOpenChange={(open) => { if (!open) router.get(destination, {}, { preserveScroll: true }); }}>
            <DrawerContent className="sm:max-w-5xl">
                <DrawerHeader>
                    <DrawerTitle>{title}</DrawerTitle>{description}</DrawerHeader>
                <DrawerBody>{children}</DrawerBody>
                <DrawerFooter className={footerClassName}>
                    <DrawerClose asChild><Button type="button" variant="outline">Tutup</Button>
                    </DrawerClose>
                    {footer}
                </DrawerFooter>
            </DrawerContent>
        </Drawer>
    );
}
