import type { PaginationLink } from '@/components/common/pagination-links';

export function paginateRows<T>(rows: readonly T[], requestedPage: number, requestedLimit: number) {
    const limit = Number.isFinite(requestedLimit) ? Math.max(1, Math.trunc(requestedLimit)) : 15;
    const total = rows.length;
    const lastPage = Math.max(1, Math.ceil(total / limit));
    const page = Number.isFinite(requestedPage) ? Math.min(lastPage, Math.max(1, Math.trunc(requestedPage))) : 1;
    const offset = (page - 1) * limit;
    const links: PaginationLink[] = [];
    const link = (label: string, target: number, enabled = true) => ({ label, page: target, url: enabled ? '#' : null, active: target === page && label === String(target) });
    links.push(link('Previous', page - 1, page > 1));
    const pages = [...new Set([1, ...Array.from({ length: 5 }, (_, index) => page - 2 + index).filter((value) => value > 1 && value < lastPage), lastPage])];
    pages.forEach((value, index) => {
        if (index > 0 && value - pages[index - 1] > 1) links.push({ label: '…', url: null, active: false });
        links.push(link(String(value), value));
    });
    links.push(link('Next', page + 1, page < lastPage));
    return { rows: rows.slice(offset, offset + limit), page, limit, total, lastPage, from: total ? offset + 1 : 0, to: Math.min(offset + limit, total), offset, links };
}
