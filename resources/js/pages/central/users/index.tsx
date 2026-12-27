import { useConfirmation } from '@/components/common/confirmation-modal';
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from '@/components/ui/table';
import { DataTableRow } from '@/components/common/data-table-row';
import { Drawer, DrawerBody, DrawerClose, DrawerContent, DrawerDescription, DrawerFooter, DrawerHeader, DrawerTitle, DrawerTrigger } from '@/components/common/drawer';
import { EmptyState } from '@/components/common/empty-state';
import { PageHeader } from '@/components/common/page-header';
import {
    PaginationLinks,
    type PaginationLink,
} from '@/components/common/pagination-links';
import { RecordCheckbox as Checkbox, RecordForm as Form, RecordInput as Input, RecordSelect, RecordView } from '@/components/common/record-fields';
import InputError from '@/components/input-error';
import { Badge } from '@/components/ui/badge';
import { Button } from '@/components/ui/button';
import { Card, CardContent, CardHeader, CardTitle } from '@/components/ui/card';
import { Head, router } from '@inertiajs/react';
import {
    Building2,
    Mail,
    MoreHorizontal,
    Pencil,
    Send,
    Trash2,
    UserPlus,
    Users,
} from 'lucide-react';
import { useState } from 'react';

import {
    DropdownMenu,
    DropdownMenuContent,
    DropdownMenuItem,
    DropdownMenuLabel,
    DropdownMenuSeparator,
    DropdownMenuTrigger,
} from '@/components/ui/dropdown-menu';

import { Label } from '@/components/ui/label';

type Store = { id: number; code: string; name: string };
type User = {
    id: number;
    name: string;
    email: string;
    role: string;
    is_active: boolean;
    has_pending_invitation?: boolean;
    invitation_token?: string | null;
    stores: Store[];
};
type Props = {
    auth: { user: { id: number } };
    users: {
        data: User[];
        links: PaginationLink[];
        current_page?: number;
        per_page?: number;
    };
    stores: Store[];
    roles: { value: string; label: string }[];
};

export default function UserIndex({ auth, users, stores, roles }: Props) {
    const confirmAction = useConfirmation();
    const [detailMode, setDetailMode] = useState(false);
    const [createDialogOpen, setCreateDialogOpen] = useState(false);
    const [editingUser, setEditingUser] = useState<User | null>(null);
    const [assigningUser, setAssigningUser] = useState<User | null>(null);
    const [isInviteMode, setIsInviteMode] = useState(true);
    const [selectedRole, setSelectedRole] = useState(
        roles[0]?.value || 'STORE_PIC',
    );

    const roleLabels: Record<string, string> = {
        CENTRAL_ADMIN: 'Admin Purchasing Pusat',
        STORE_PIC: 'PIC Operasional Toko',
        SUPER_ADMIN: 'Super Administrator',
    };

    const currentPage = users.current_page || 1;
    const perPage = users.per_page || 15;

    return (
        <>
            <Head title="Manajemen Pengguna & PIC — Tulola Purchasing" />
            <main className="flex flex-1 flex-col gap-5 p-4 md:p-6">
                <PageHeader
                    badge="Akses"
                    title="Pengguna"
                    actions={
                        <Drawer
                            open={createDialogOpen}
                            onOpenChange={setCreateDialogOpen}
                        >
                            <DrawerTrigger asChild>
                                <Button size="sm" className="h-8 shadow-xs">
                                    <UserPlus className="mr-1.5 size-3.5" />
                                    Tambah Pengguna
                                </Button>
                            </DrawerTrigger>
                            <DrawerContent className="sm:max-w-2xl">
                                <DrawerHeader>
                                    <DrawerTitle className="text-base font-semibold">
                                        Tambah Pengguna Baru
                                    </DrawerTitle>
                                    <DrawerDescription className="text-xs">
                                        Undang staf atau buat akun baru untuk
                                        sistem purchasing.
                                    </DrawerDescription>
                                </DrawerHeader>
                                <Form
                                    action="/central/users"
                                    method="post"
                                    className="flex min-h-0 flex-1 flex-col"
                                    onSuccess={() => setCreateDialogOpen(false)}
                                    resetOnSuccess
                                >
                                    {({ errors, processing }) => (
                                        <>
                                            <DrawerBody><div className="grid grid-cols-2 gap-1 rounded-lg border border-border/80 bg-muted/40 p-1 text-xs">
                                    <button
                                        type="button"
                                        onClick={() => setIsInviteMode(true)}
                                        className={`rounded-md py-1.5 text-center font-medium transition-colors ${
                                            isInviteMode
                                                ? 'bg-card text-foreground shadow-xs'
                                                : 'text-muted-foreground hover:text-foreground'
                                        }`}
                                    >
                                        Undang via Email
                                    </button>
                                    <button
                                        type="button"
                                        onClick={() => setIsInviteMode(false)}
                                        className={`rounded-md py-1.5 text-center font-medium transition-colors ${
                                            !isInviteMode
                                                ? 'bg-card text-foreground shadow-xs'
                                                : 'text-muted-foreground hover:text-foreground'
                                        }`}
                                    >
                                        Input Password Manual
                                    </button>
                                </div>
                                                <Input
                                                    type="hidden"
                                                    name="send_invitation"
                                                    value={isInviteMode ? '1' : '0'}
                                                />

                                                <div className="space-y-1">
                                                <Label
                                                    htmlFor="create-name"
                                                    className="text-xs font-medium"
                                                >
                                                    Nama Lengkap *
                                                </Label>
                                                <Input
                                                    id="create-name"
                                                    name="name"
                                                    className="h-8.5 text-xs"
                                                    placeholder="Nama staf"
                                                    required
                                                />
                                                <InputError
                                                    message={errors.name}
                                                />
                                            </div>

                                                <div className="space-y-1">
                                                <Label
                                                    htmlFor="create-email"
                                                    className="text-xs font-medium"
                                                >
                                                    Alamat Email *
                                                </Label>
                                                <Input
                                                    id="create-email"
                                                    name="email"
                                                    type="email"
                                                    className="h-8.5 text-xs"
                                                    placeholder="email@contoh.com"
                                                    required
                                                />
                                                <InputError
                                                    message={errors.email}
                                                />
                                            </div>

                                                <div className="space-y-1">
                                                    <Label
                                                    htmlFor="create-role"
                                                    className="text-xs font-medium"
                                                >
                                                    Peran / Role *
                                                </Label>
                                                    <RecordSelect
                                                        id="create-role"
                                                        name="role"
                                                        value={selectedRole}
                                                        onChange={(e) =>
                                                            setSelectedRole(
                                                                e.target.value,
                                                            )
                                                        }
                                                        className="form-select-custom h-8.5 w-full text-xs"
                                                        required
                                                    >
                                                        {roles.map((r) => (
                                                            <option
                                                        key={r.value}
                                                        value={r.value}
                                                    >
                                                        {r.label}
                                                    </option>
                                                        ))}
                                                    </RecordSelect>
                                                    <InputError message={errors.role} />
                                                </div>

                                                {/* Optional Store Assignment when role is STORE_PIC */}
                                                {selectedRole === 'STORE_PIC' && (
                                                    <div className="space-y-1.5 rounded-lg border border-border/70 bg-muted/20 p-2.5">
                                                        <Label
                                                        htmlFor="create-store"
                                                        className="text-xs font-medium"
                                                    >
                                                        Tugaskan ke Toko Cabang
                                                        (Opsional)
                                                    </Label>
                                                        <RecordSelect
                                                            id="create-store"
                                                            name="store_id"
                                                            className="form-select-custom h-8.5 w-full text-xs"
                                                            defaultValue=""
                                                        >
                                                            <option value="">
                                                            -- Pilih Toko Cabang
                                                            Penugasan --
                                                        </option>
                                                            {stores.map((s) => (
                                                                <option
                                                                key={s.id}
                                                                value={s.id}
                                                            >
                                                                [{s.code}]{' '}
                                                                {s.name}
                                                            </option>
                                                            ))}
                                                        </RecordSelect>
                                                        <label className="flex items-center gap-2 pt-1 text-[11px] text-muted-foreground">
                                                            <Input
                                                                type="hidden"
                                                                name="is_pic"
                                                                value="0"
                                                            />
                                                            <Checkbox
                                                            name="is_pic"
                                                            value="1"
                                                            defaultChecked
                                                        />
                                                            <span>
                                                            Tetapkan sebagai PIC
                                                            Utama toko cabang
                                                            ini
                                                        </span>
                                                        </label>
                                                    </div>
                                                )}

                                                {isInviteMode ? (
                                                    <div className="flex items-start gap-2.5 rounded-lg border border-blue-500/20 bg-blue-500/5 p-3 text-xs text-muted-foreground">
                                                    <Mail className="mt-0.5 size-4 shrink-0 text-blue-600" />
                                                    <span>
                                                        Tautan email akan
                                                        dikirim ke staf. Staf
                                                        akan membuat kata sandi
                                                        sendiri saat mengklik
                                                        link undangan. Status
                                                        akun otomatis{' '}
                                                        <strong>
                                                            Menunggu Aktivasi
                                                        </strong>
                                                        .
                                                    </span>
                                                </div>
                                                ) : (
                                                    <>
                                                        <div className="space-y-1">
                                                        <Label
                                                            htmlFor="create-password"
                                                            className="text-xs font-medium"
                                                        >
                                                            Kata Sandi *
                                                        </Label>
                                                        <Input
                                                            id="create-password"
                                                            name="password"
                                                            type="password"
                                                            className="h-8.5 text-xs"
                                                            placeholder="Minimal 8 karakter"
                                                            required
                                                        />
                                                        <InputError
                                                            message={
                                                                errors.password
                                                            }
                                                        />
                                                    </div>

                                                        <div className="space-y-1">
                                                        <Label
                                                            htmlFor="create-pass-confirm"
                                                            className="text-xs font-medium"
                                                        >
                                                            Konfirmasi Sandi *
                                                        </Label>
                                                        <Input
                                                            id="create-pass-confirm"
                                                            name="password_confirmation"
                                                            type="password"
                                                            className="h-8.5 text-xs"
                                                            placeholder="Ulangi kata sandi"
                                                            required
                                                        />
                                                    </div>

                                                        <label className="flex items-center gap-2 pt-1 text-xs">
                                                            <Input
                                                                type="hidden"
                                                                name="is_active"
                                                                value="0"
                                                            />
                                                            <Checkbox
                                                            name="is_active"
                                                            value="1"
                                                            defaultChecked
                                                        />
                                                            <span>
                                                            Akun Langsung Aktif
                                                        </span>
                                                        </label>
                                                    </>
                                                )}

                                            </DrawerBody>
                                            <DrawerFooter>
                                                <Button
                                                    type="button"
                                                    variant="outline"
                                                    size="sm"
                                                    className="h-8 text-xs"
                                                    onClick={() =>
                                                        setCreateDialogOpen(
                                                            false,
                                                        )
                                                    }
                                                >Tutup</Button>
                                                <Button
                                                    type="submit"
                                                    size="sm"
                                                    className="h-8 text-xs font-medium"
                                                    disabled={processing}
                                                >
                                                    {isInviteMode
                                                        ? 'Kirim Undangan'
                                                        : 'Simpan Pengguna'}
                                                </Button>
                                            </DrawerFooter>
                                        </>
                                    )}
                                </Form>
                            </DrawerContent>
                        </Drawer>
                    }
                />

                {/* Main Full-Width Data Table Card */}
                <Card className="border-border/70 shadow-2xs">
                    <CardHeader className="border-b border-border/40 px-4 py-3">
                        <div className="flex items-center justify-between">
                            <div className="flex items-center gap-2">
                                <Users className="size-4 text-primary" />
                                <CardTitle className="text-sm font-semibold">
                                    Daftar Pengguna ({users.data.length})
                                </CardTitle>
                            </div>
                        </div>
                    </CardHeader>
                    <CardContent className="p-0">
                        {users.data.length === 0 ? (
                            <EmptyState
                                icon={Users}
                                title="Belum ada pengguna terdaftar"
                            />
                        ) : (
                            <div className="overflow-x-auto">
                                <Table className="w-full border-collapse text-left text-xs">
                                    <TableHeader>
                                        <TableRow className="border-b border-border/60 bg-muted/30 font-medium text-muted-foreground">
                                            <TableHead className="w-12 px-3 py-2.5 text-center">
                                                #
                                            </TableHead>
                                            <TableHead className="px-3 py-2.5">
                                                Nama Pengguna
                                            </TableHead>
                                            <TableHead className="px-3 py-2.5">
                                                Email
                                            </TableHead>
                                            <TableHead className="px-3 py-2.5">
                                                Peran / Otoritas
                                            </TableHead>
                                            <TableHead className="px-3 py-2.5">
                                                Penugasan Toko Cabang
                                            </TableHead>
                                            <TableHead className="px-3 py-2.5 text-center">
                                                Status
                                            </TableHead>
                                            <TableHead className="w-16 px-3 py-2.5 text-center">
                                                Aksi
                                            </TableHead>
                                        </TableRow>
                                    </TableHeader>
                                    <TableBody className="divide-y divide-border/40">
                                        {users.data.map((user, idx) => (
                                            <DataTableRow
                                                key={user.id}
                                                className="transition-colors hover:bg-muted/30"
                                             onOpen={() => { setDetailMode(true); setEditingUser(user); }}>
                                                <TableCell className="px-3 py-2.5 text-center font-mono text-[11px] text-muted-foreground">
                                                    {(currentPage - 1) *
                                                        perPage +
                                                        idx +
                                                        1}
                                                </TableCell>
                                                <TableCell className="px-3 py-2.5 font-semibold text-foreground">
                                                    {user.name}
                                                </TableCell>
                                                <TableCell className="px-3 py-2.5 text-muted-foreground">
                                                    {user.email}
                                                </TableCell>
                                                <TableCell className="px-3 py-2.5">
                                                    <Badge
                                                        variant="outline"
                                                        className="text-[10px] font-semibold"
                                                    >
                                                        {roleLabels[
                                                            user.role
                                                        ] ?? user.role}
                                                    </Badge>
                                                </TableCell>
                                                <TableCell className="px-3 py-2.5">
                                                    {user.stores.length ===
                                                    0 ? (
                                                        <span className="text-[11px] text-muted-foreground italic">
                                                            {user.role ===
                                                            'STORE_PIC'
                                                                ? 'Belum ada toko'
                                                                : 'Akses Global'}
                                                        </span>
                                                    ) : (
                                                        <div className="flex flex-wrap gap-1">
                                                            {user.stores.map(
                                                                (s) => (
                                                                    <Badge
                                                                        key={
                                                                            s.id
                                                                        }
                                                                        variant="secondary"
                                                                        className="px-1.5 py-0 text-[10px]"
                                                                    >
                                                                        {s.name}
                                                                    </Badge>
                                                                ),
                                                            )}
                                                        </div>
                                                    )}
                                                </TableCell>
                                                <TableCell className="px-3 py-2.5 text-center">
                                                    {user.has_pending_invitation ||
                                                    (user.invitation_token !==
                                                        null &&
                                                        user.invitation_token !==
                                                            undefined) ? (
                                                        <Badge
                                                            variant="outline"
                                                            className="inline-flex items-center gap-1 border-blue-500/30 bg-blue-500/10 text-[10px] text-blue-700 dark:text-blue-300"
                                                        >
                                                            <Mail className="size-3 text-blue-600" />
                                                            Menunggu Aktivasi
                                                        </Badge>
                                                    ) : (
                                                        <Badge
                                                            variant={
                                                                user.is_active
                                                                    ? 'default'
                                                                    : 'secondary'
                                                            }
                                                            className="text-[10px]"
                                                        >
                                                            {user.is_active
                                                                ? 'Aktif'
                                                                : 'Nonaktif'}
                                                        </Badge>
                                                    )}
                                                </TableCell>
                                                <TableCell className="px-3 py-2.5 text-center">
                                                    <DropdownMenu>
                                                        <DropdownMenuTrigger
                                                            asChild
                                                        >
                                                            <Button
                                                                variant="ghost"
                                                                size="icon"
                                                                className="size-7 text-muted-foreground hover:text-foreground"
                                                            >
                                                                <MoreHorizontal className="size-4" />
                                                                <span className="sr-only">
                                                                    Aksi
                                                                </span>
                                                            </Button>
                                                        </DropdownMenuTrigger>
                                                        <DropdownMenuContent
                                                            align="end"
                                                            className="w-44 text-xs"
                                                        >
                                                            <DropdownMenuLabel className="text-[10px] text-muted-foreground">
                                                                Tindakan
                                                            </DropdownMenuLabel>
                                                            {(user.has_pending_invitation ||
                                                                user.invitation_token) && (
                                                                    <DropdownMenuItem
                                                                    onClick={() =>
                                                                        router.post(
                                                                            `/central/users/${user.id}/resend-invitation`,
                                                                        )
                                                                    }
                                                                    className="cursor-pointer font-medium text-blue-600 dark:text-blue-400"
                                                                >
                                                                    <Send className="mr-2 size-3.5" />
                                                                    Kirim Ulang
                                                                    Undangan
                                                                </DropdownMenuItem>
                                                                )}
                                                            <DropdownMenuItem onClick={() => { setDetailMode(true); setEditingUser(user); }}>Detail Pengguna</DropdownMenuItem>
                                                            <DropdownMenuItem
                                                                onClick={() => { setDetailMode(false); setEditingUser(user); }}
                                                                className="cursor-pointer"
                                                            >
                                                                <Pencil className="mr-2 size-3.5" />
                                                                Edit Data
                                                            </DropdownMenuItem>
                                                            {user.role ===
                                                                'STORE_PIC' && (
                                                                    <DropdownMenuItem
                                                                    onClick={() =>
                                                                        setAssigningUser(
                                                                            user,
                                                                        )
                                                                    }
                                                                    className="cursor-pointer"
                                                                >
                                                                    <Building2 className="mr-2 size-3.5" />
                                                                    Atur Toko
                                                                    Cabang
                                                                </DropdownMenuItem>
                                                                )}
                                                            {user.id !==
                                                                auth.user
                                                                    .id && (
                                                                    <>
                                                                        <DropdownMenuSeparator />
                                                                        <DropdownMenuItem
                                                                        onClick={() => confirmAction({ title: 'Hapus Pengguna', description: `Hapus pengguna ${user.name}? Tindakan ini tidak dapat dibatalkan.`, url: `/central/users/${user.id}`, method: 'delete', confirmLabel: 'Hapus', destructive: true })}
                                                                        className="cursor-pointer text-destructive focus:text-destructive"
                                                                    >
                                                                        <Trash2 className="mr-2 size-3.5" />
                                                                        Hapus
                                                                        Pengguna
                                                                    </DropdownMenuItem>
                                                                    </>
                                                                )}
                                                        </DropdownMenuContent>
                                                    </DropdownMenu>
                                                </TableCell>
                                            </DataTableRow>
                                        ))}
                                    </TableBody>
                                </Table>
                            </div>
                        )}
                        <div className="border-t border-border/40 p-3">
                            <PaginationLinks pagination={users} />
                        </div>
                    </CardContent>
                </Card>

                {/* Edit User Dialog */}
                {editingUser && (
                    <RecordView readOnly={detailMode}>
                        <Drawer
                            open={!!editingUser}
                            onOpenChange={(open) => !open && setEditingUser(null)}
                        >
                            <DrawerContent className="sm:max-w-2xl">
                                <DrawerHeader>
                                    <DrawerTitle className="text-base font-semibold">
                                        {detailMode ? 'Detail' : 'Edit'} Pengguna: {editingUser.name}
                                    </DrawerTitle>
                                </DrawerHeader>
                                <Form
                                    action={`/central/users/${editingUser.id}`}
                                    method="put"
                                    className="flex min-h-0 flex-1 flex-col"
                                    onSuccess={() => setEditingUser(null)}
                                >
                                    {({ errors, processing }) => (
                                        <>
                                            <DrawerBody>
                                                <div className="space-y-1">
                                            <Label className="text-xs font-medium">
                                                Nama Lengkap *
                                            </Label>
                                            <Input
                                                name="name"
                                                defaultValue={editingUser.name}
                                                required
                                                className="h-8.5 text-xs"
                                            />
                                            <InputError message={errors.name} />
                                        </div>

                                                <div className="space-y-1">
                                            <Label className="text-xs font-medium">
                                                Email *
                                            </Label>
                                            <Input
                                                name="email"
                                                type="email"
                                                defaultValue={editingUser.email}
                                                required
                                                className="h-8.5 text-xs"
                                            />
                                            <InputError
                                                message={errors.email}
                                            />
                                        </div>

                                                <div className="space-y-1">
                                                    <Label className="text-xs font-medium">
                                                Peran / Otoritas *
                                            </Label>
                                                    <RecordSelect
                                                        name="role"
                                                        defaultValue={editingUser.role}
                                                        className="form-select-custom h-8.5 w-full text-xs"
                                                    >
                                                        {roles.map((r) => (
                                                            <option
                                                        key={r.value}
                                                        value={r.value}
                                                    >
                                                        {r.label}
                                                    </option>
                                                        ))}
                                                    </RecordSelect>
                                                    <InputError message={errors.role} />
                                                </div>

                                                {!detailMode && (<div className="space-y-1">
                                            <Label className="text-xs font-medium">
                                                Kata Sandi Baru (Opsional)
                                            </Label>
                                            <Input
                                                name="password"
                                                type="password"
                                                placeholder="Kosongkan jika tetap"
                                                className="h-8.5 text-xs"
                                            />
                                        </div>)}

                                                {!detailMode && (<div className="space-y-1">
                                            <Label className="text-xs font-medium">
                                                Konfirmasi Sandi Baru
                                            </Label>
                                            <Input
                                                name="password_confirmation"
                                                type="password"
                                                placeholder="Ulangi sandi baru"
                                                className="h-8.5 text-xs"
                                            />
                                        </div>)}

                                                <label className="flex items-center gap-2 pt-1 text-xs">
                                                    <Input
                                                        type="hidden"
                                                        name="is_active"
                                                        value="0"
                                                    />
                                                    <Checkbox
                                                name="is_active"
                                                value="1"
                                                defaultChecked={
                                                    editingUser.is_active
                                                }
                                            />
                                                    <span>Akun Aktif Bisa Login</span>
                                                </label>
                                            </DrawerBody>{detailMode ? <DrawerFooter><Button type="button" variant="outline" onClick={() => setEditingUser(null)}>Tutup</Button><Button type="button" onClick={() => setDetailMode(false)}>Edit Pengguna</Button>
                                            </DrawerFooter> : (<DrawerFooter>
                                                <Button
                                                type="button"
                                                variant="outline"
                                                size="sm"
                                                className="h-8 text-xs"
                                                onClick={() =>
                                                    setEditingUser(null)
                                                }
                                            >Tutup</Button>
                                                <Button
                                                type="submit"
                                                size="sm"
                                                className="h-8 text-xs font-medium"
                                                disabled={processing}
                                            >
                                                Perbarui Akun
                                            </Button>
                                            </DrawerFooter>)}
                                        </>
                                    )}
                                </Form>
                            </DrawerContent>
                        </Drawer>
                    </RecordView>
                )}

                {/* Manage Store Assignments Dialog */}
                {assigningUser && (
                    <Drawer
                        open={!!assigningUser}
                        onOpenChange={(open) => !open && setAssigningUser(null)}
                    >
                        <DrawerContent className="sm:max-w-2xl">
                            <DrawerHeader>
                                <DrawerTitle className="text-base font-semibold">
                                    Penugasan Toko Cabang: {assigningUser.name}
                                </DrawerTitle>

                            </DrawerHeader>
                            <DrawerBody><div className="space-y-4 pt-2">
                                <div className="space-y-2">
                                    <Label className="text-xs font-semibold text-muted-foreground uppercase">
                                        Toko yang Sedang Ditugaskan:
                                    </Label>
                                    {(users.data.find((user) => user.id === assigningUser.id) ?? assigningUser).stores.length === 0 ? (
                                        <p className="text-xs text-muted-foreground italic">
                                            Belum ada penugasan.
                                        </p>
                                    ) : (
                                        <div className="space-y-1.5">
                                            {(users.data.find((user) => user.id === assigningUser.id) ?? assigningUser).stores.map((st) => (
                                                <div
                                                    key={st.id}
                                                    className="flex items-center justify-between rounded-md border border-border/50 bg-muted/20 p-2 text-xs"
                                                >
                                                    <span className="font-medium text-foreground">
                                                        {st.name} ({st.code})
                                                    </span>
                                                    <Button type="button" variant="ghost" size="icon" aria-label={`Lepas penugasan ${st.name}`} onClick={() => confirmAction({ title: 'Lepas Penugasan', description: `Lepas penugasan ${assigningUser.name} dari ${st.name}?`, method: 'delete', url: `/central/stores/${st.id}/users/${assigningUser.id}`, confirmLabel: 'Lepas Penugasan', destructive: true })}><Trash2 className="size-3.5" /></Button>

                                                </div>
                                            ))}
                                        </div>
                                    )}
                                </div>

                                <div className="border-t border-border/50 pt-3">
                                    <Label className="text-xs font-semibold text-muted-foreground uppercase">
                                        Tambah Penugasan Toko Cabang:
                                    </Label>
                                    <AssignmentForm
                                        userId={assigningUser.id}
                                        stores={stores.filter(
                                            (s) =>
                                                !(users.data.find((user) => user.id === assigningUser.id) ?? assigningUser).stores.some(
                                                    (as) => as.id === s.id,
                                                ),
                                        )}
                                        onAssigned={() =>
                                            setAssigningUser(null)
                                        }
                                    />
                                </div>
                            </div>
                            </DrawerBody>
                            <DrawerFooter>
                                <DrawerClose asChild><Button type="button" variant="outline">Tutup</Button>
                                </DrawerClose>
                            </DrawerFooter>
                        </DrawerContent>
                    </Drawer>
                )}
            </main>
        </>
    );
}

UserIndex.layout = {
    breadcrumbs: [
        { title: 'Portal Pusat', href: '/central/dashboard' },
        { title: 'Pengguna', href: '/central/users' },
    ],
};

function AssignmentForm({
    userId,
    stores,
    onAssigned,
}: {
    userId: number;
    stores: Store[];
    onAssigned: () => void;
}) {
    const [storeId, setStoreId] = useState('');

    if (stores.length === 0) {
        return (
            <p className="mt-1 text-xs text-muted-foreground">
                Semua toko cabang sudah ditugaskan.
            </p>
        );
    }

    return (
        <Form
            action={`/central/stores/${storeId}/users`}
            method="post"
            className="flex gap-2 pt-2"
            onSuccess={onAssigned}
        >
            {({ processing }) => (
                <>
                    <Input type="hidden" name="user_id" value={userId} />
                    <Input type="hidden" name="is_pic" value="1" />
                    <RecordSelect
                        value={storeId}
                        onChange={(e) => setStoreId(e.target.value)}
                        className="form-select-custom h-8.5 flex-1 text-xs"
                        required
                    >
                        <option value="">Pilih toko cabang...</option>
                        {stores.map((st) => (
                            <option key={st.id} value={st.id}>
                                {st.name} ({st.code})
                            </option>
                        ))}
                    </RecordSelect>
                    <Button
                        type="submit"
                        size="sm"
                        disabled={!storeId || processing}
                        className="h-8.5 shrink-0 text-xs"
                    >
                        Tugaskan
                    </Button>
                </>
            )}
        </Form>
    );
}
