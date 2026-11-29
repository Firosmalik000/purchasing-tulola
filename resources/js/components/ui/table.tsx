import type { ComponentProps } from 'react';
import { cn } from '@/lib/utils';

export function Table({ className, ...props }: ComponentProps<'table'>) {
    return <table data-slot="table" className={cn('w-full caption-bottom text-sm', className)} {...props} />;
}
export function TableHeader(props: ComponentProps<'thead'>) { return <thead data-slot="table-header" {...props} />; }
export function TableBody(props: ComponentProps<'tbody'>) { return <tbody data-slot="table-body" {...props} />; }
export function TableFooter(props: ComponentProps<'tfoot'>) { return <tfoot data-slot="table-footer" {...props} />; }
export function TableRow({ className, ...props }: ComponentProps<'tr'>) {
    return <tr data-slot="table-row" className={cn('transition-colors', className)} {...props} />;
}
export function TableHead(props: ComponentProps<'th'>) { return <th data-slot="table-head" scope="col" {...props} />; }
export function TableCell(props: ComponentProps<'td'>) { return <td data-slot="table-cell" {...props} />; }
export function TableCaption(props: ComponentProps<'caption'>) { return <caption data-slot="table-caption" {...props} />; }
