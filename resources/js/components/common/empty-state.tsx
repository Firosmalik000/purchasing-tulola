import type { LucideIcon } from 'lucide-react';
import type { ReactNode } from 'react';
import { cn } from '@/lib/utils';

type EmptyStateProps = {
    icon: LucideIcon;
    title: string;
    description?: string;
    action?: ReactNode;
    className?: string;
};

export function EmptyState({
    icon: Icon,
    title,
    description,
    action,
    className,
}: EmptyStateProps) {
    return (
        <div
            className={cn(
                'flex min-h-48 flex-col items-center justify-center rounded-xl border border-dashed border-border/80 bg-card/60 p-5 text-center backdrop-blur-xs',
                className,
            )}
        >
            <div className="relative mb-3 flex size-11 items-center justify-center rounded-xl bg-primary/10 ring-1 ring-primary/20">
                <Icon
                    className="size-5 text-primary"
                    aria-hidden="true"
                />
            </div>
            <h3 className="text-sm font-semibold tracking-tight text-foreground">
                {title}
            </h3>
            {description && <p className="mt-1 max-w-sm text-xs leading-relaxed text-muted-foreground">{description}</p>}
            {action && <div className="mt-4">{action}</div>}
        </div>
    );
}
