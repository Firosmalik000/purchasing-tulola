import { Checkbox } from '@/components/ui/checkbox';
import { DateInput } from '@/components/ui/date-input';
import { Input } from '@/components/ui/input';
import { cn } from '@/lib/utils';
import { Form } from '@inertiajs/react';
import { Children, createContext, isValidElement, useContext, type ComponentProps, type ReactNode } from 'react';

const ReadOnlyContext = createContext(false);
export function useRecordReadOnly() { return useContext(ReadOnlyContext); }
export function RecordView({ readOnly, children }: { readOnly: boolean; children: ReactNode; }) {
    return <ReadOnlyContext.Provider value={readOnly}>{children}</ReadOnlyContext.Provider>;
}
export function FieldValue({ children, className }: { children?: ReactNode; className?: string; }) {
    return <p data-slot="field-value" className={cn('min-h-9 whitespace-pre-wrap break-words py-2 text-sm font-medium text-foreground', className)}>{children === '' || children == null ? '—' : children}</p>;
}
export function RecordInput(props: ComponentProps<typeof Input>) {
    const readOnly = useContext(ReadOnlyContext);
    if (!readOnly) return <Input {...props} />;
    if (props.type === 'hidden' || props.type === 'file') return null;
    return <FieldValue>{props.type === 'password' ? '••••••••' : props.value ?? props.defaultValue}</FieldValue>;
}
export function RecordTextarea(props: ComponentProps<'textarea'>) {
    return useContext(ReadOnlyContext) ? <FieldValue>{props.value ?? props.defaultValue}</FieldValue> : <textarea {...props} />;
}
function optionLabel(children: ReactNode, value: string): ReactNode {
    for (const child of Children.toArray(children)) {
        if (!isValidElement<{ value?: string | number; children?: ReactNode; }>(child)) continue;
        if (child.type === 'option' && String(child.props.value) === value) return child.props.children;
        const nested = optionLabel(child.props.children, value);
        if (nested != null) return nested;
    }
    return null;
}
export function RecordSelect(props: ComponentProps<'select'>) {
    const readOnly = useContext(ReadOnlyContext);
    if (!readOnly) return <select {...props} />;
    const value = props.value ?? props.defaultValue;
    return <FieldValue>{optionLabel(props.children, String(value ?? '')) ?? value}</FieldValue>;
}
export function RecordCheckbox(props: ComponentProps<typeof Checkbox>) {
    return useContext(ReadOnlyContext) ? <span className="font-medium">{(props.checked ?? props.defaultChecked) === true ? 'Aktif' : 'Nonaktif'}</span> : <Checkbox {...props} />;
}
export function RecordDateInput(props: ComponentProps<typeof DateInput>) {
    const readOnly = useContext(ReadOnlyContext);
    if (!readOnly) return <DateInput {...props} />;
    const value = props.value ?? props.defaultValue;
    const parts = value?.split('-');
    return <FieldValue>{parts?.length === 3 ? `${parts[2]}/${parts[1]}/${parts[0]}` : value}</FieldValue>;
}
type RecordFormProps = Omit<ComponentProps<typeof Form>, 'children'> & {
    children: ReactNode | ((state: { errors: Record<string, string>; processing: boolean; }) => ReactNode);
};
export function RecordForm(props: RecordFormProps) {
    const readOnly = useContext(ReadOnlyContext);
    if (!readOnly) return <Form {...props} />;
    return <div className={props.className}>{typeof props.children === 'function' ? props.children({ errors: {}, processing: false }) : props.children}</div>;
}
