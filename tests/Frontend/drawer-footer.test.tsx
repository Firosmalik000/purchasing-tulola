import { Fragment, isValidElement, type ReactElement } from 'react';
import { expect, test } from 'bun:test';
import { renderToStaticMarkup } from 'react-dom/server';
import { DrawerFooter } from '../../resources/js/components/common/drawer';

test('footer separates dismiss from conditional fragment actions and retains form ownership', () => {
    const html = renderToStaticMarkup(
        <DrawerFooter>
            <button type="button">Tutup</button>
            <>{false && <button>Hidden</button>}<button type="button">Edit</button><button type="submit" form="save-record" disabled>Simpan</button></>
        </DrawerFooter>,
    );
    const split = html.indexOf('data-slot="drawer-actions"');
    expect(split).toBeGreaterThan(html.indexOf('Tutup'));
    expect(html.slice(split)).toContain('Edit');
    expect(html.slice(split)).toContain('type="submit" form="save-record" disabled=""');
    expect(html).not.toContain('Hidden');
});

test('dismiss-only footer has no empty actions group and forwards accessibility props', () => {
    const html = renderToStaticMarkup(<DrawerFooter aria-label="Aksi drawer"><button>Tutup</button></DrawerFooter>);
    expect(html).toContain('aria-label="Aksi drawer"');
    expect(html).not.toContain('data-slot="drawer-actions"');
});

test('nested fragments keep action order while absent dismiss alternatives are omitted', () => {
    const html = renderToStaticMarkup(<DrawerFooter><button>Tutup</button><>{null}<><button>Edit</button><button>Kirim</button></></></DrawerFooter>);
    expect(html.indexOf('Tutup')).toBeLessThan(html.indexOf('data-slot="drawer-actions"'));
    expect(html.indexOf('Edit')).toBeLessThan(html.indexOf('Kirim'));
});


test('switching Review to approval preserves the fragment boundary so the clicked node cannot become a submit button', () => {
    const makeFooter = (reviewing: boolean) => DrawerFooter({ children: [
        <button key="close" type="button">Tutup</button>,
        reviewing ? <><button type="button">Batal Review</button><button type="submit" form="review">Setujui</button></> : <button type="button">Review</button>,
    ] });
    const actions = (footer: ReactElement<{ children: ReactElement[] }>) => footer.props.children[1].props.children;
    const before = actions(makeFooter(false));
    const after = actions(makeFooter(true));
    expect(isValidElement(before[0]) && before[0].type).toBe('button');
    expect(isValidElement(after[0]) && after[0].type).toBe(Fragment);
    // React replaces differing element types instead of reusing the clicked button as submit.
    expect(before[0].type).not.toBe(after[0].type);
});
