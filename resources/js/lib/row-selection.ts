/** Keep full selected records so preview and payload agree across paginator pages. */
export function toggleSelectedRows<T extends { id: number }>(selected: readonly T[], rows: readonly T[]): T[] {
    const ids = new Set(rows.map((row) => row.id));
    if (rows.every((row) => selected.some((entry) => entry.id === row.id))) {
        return selected.filter((row) => !ids.has(row.id));
    }
    return [...selected.filter((row) => !ids.has(row.id)), ...rows];
}
