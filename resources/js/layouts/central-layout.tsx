import { DrawerPageHost } from '@/components/common/page-drawer';
import AppSidebarLayout from '@/layouts/app/app-sidebar-layout';
import type { AppLayoutProps } from '@/types';

export default function CentralLayout(props: AppLayoutProps) {
    return <AppSidebarLayout {...props}>
        <DrawerPageHost>{props.children}</DrawerPageHost></AppSidebarLayout>;
}
