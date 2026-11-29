/** Match complete path segments so /orders-old never activates /orders. */
export function navigationPathMatches(target: string, current: string, includeChildren = false): boolean {
    try {
        const base = 'http://localhost';
        const normalize = (url: string) => new URL(url, base).pathname.replace(/\/+$/, '') || '/';
        const path = normalize(target);
        const currentPath = normalize(current);
        return currentPath === path || (includeChildren && path !== '/' && currentPath.startsWith(`${path}/`));
    } catch {
        return false;
    }
}
