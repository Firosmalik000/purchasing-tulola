type Store = { code: string; name: string };

export function orderDestination(stores: readonly Store[], fallback?: Store | null): Store | null {
    const destinations = [...new Map(stores.map((store) => [store.code, store])).values()];
    if (destinations.length === 0) return fallback ?? null;
    return { code: destinations.map((store) => store.code).join(', '), name: destinations.map((store) => store.name).join(', ') };
}
