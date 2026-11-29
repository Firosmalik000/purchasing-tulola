import { expect, test, mock } from 'bun:test';
import { renderToStaticMarkup } from 'react-dom/server';
import { ConfirmationModal, ConfirmationFooter } from '../../resources/js/components/common/confirmation-modal';

test('pending confirmation prevents dismissal until the request finishes', () => {
    const change = mock(() => {});
    const pending = ConfirmationModal({ busy: true, open: true, onOpenChange: change });
    pending.props.children.props.onOpenChange(false);
    expect(change).not.toHaveBeenCalled();
    const idle = ConfirmationModal({ busy: false, open: true, onOpenChange: change });
    idle.props.children.props.onOpenChange(false);
    expect(change).toHaveBeenCalledWith(false);
});

test('pending confirmation disables cancel and submit together without changing form association', () => {
    const html = renderToStaticMarkup(<ConfirmationModal busy><ConfirmationFooter><button type="button">Kembali</button><button type="submit" form="request-form">Setujui</button></ConfirmationFooter></ConfirmationModal>);
    expect(html).toContain('<fieldset disabled=""');
    expect(html).toContain('type="submit" form="request-form"');
    expect(html).toContain('type="button"');
});

test('idle footer keeps actions enabled and optional forms do not submit on cancel', () => {
    const html = renderToStaticMarkup(<ConfirmationModal><ConfirmationFooter><button type="button">Kembali</button><button type="submit">Kirim</button></ConfirmationFooter></ConfirmationModal>);
    expect(html).not.toContain('disabled=""');
    expect(html.indexOf('Kembali')).toBeLessThan(html.indexOf('Kirim'));
});
