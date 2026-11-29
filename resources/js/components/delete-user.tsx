import { Form } from '@inertiajs/react';
import { useRef, useState } from 'react';
import ProfileController from '@/actions/App/Http/Controllers/Settings/ProfileController';
import Heading from '@/components/heading';
import InputError from '@/components/input-error';
import PasswordInput from '@/components/password-input';
import { Button } from '@/components/ui/button';
import {
    ConfirmationModal,
    ConfirmationClose,
    ConfirmationContent,
    ConfirmationDescription,
    ConfirmationFooter,
    ConfirmationTitle,
    ConfirmationTrigger,
} from '@/components/common/confirmation-modal';
import { Label } from '@/components/ui/label';

export default function DeleteUser() {
    const [deleting, setDeleting] = useState(false);
    const passwordInput = useRef<HTMLInputElement>(null);

    return (
        <div className="space-y-6">
            <Heading
                variant="small"
                title="Hapus akun"
            />
            <div className="space-y-4 rounded-lg border border-red-100 bg-red-50 p-4 dark:border-red-200/10 dark:bg-red-700/10">
                <div className="relative space-y-0.5 text-red-600 dark:text-red-100">
                    <p className="font-medium">Peringatan</p>
                    <p className="text-sm">
                        Harap berhati-hati, tindakan ini tidak dapat dibatalkan.
                    </p>
                </div>

                <ConfirmationModal busy={deleting}>
                    <ConfirmationTrigger asChild>
                        <Button
                            variant="destructive"
                            data-test="delete-user-button"
                        >
                            Hapus akun
                        </Button>
                    </ConfirmationTrigger>
                    <ConfirmationContent className="gap-4 p-5">
                        <ConfirmationTitle>
                            Apakah Anda yakin ingin menghapus akun Anda?
                        </ConfirmationTitle>
                        <ConfirmationDescription>
                            Setelah akun dihapus, seluruh data dan hak akses terkait
                            akan dihapus secara permanen. Masukkan kata sandi Anda untuk
                            mengonfirmasi penghapusan akun.
                        </ConfirmationDescription>

                        <Form
                            {...ProfileController.destroy.form()}
                            options={{
                                preserveScroll: true,
                            }}
                            onError={() => passwordInput.current?.focus()}
                            onStart={() => setDeleting(true)} onFinish={() => setDeleting(false)}
                            resetOnSuccess
                            className="space-y-6"
                        >
                            {({ resetAndClearErrors, processing, errors }) => (
                                <>
                                    <div className="grid gap-2">
                                        <Label
                                            htmlFor="password"
                                            className="sr-only"
                                        >
                                            Kata sandi
                                        </Label>

                                        <PasswordInput
                                            id="password"
                                            name="password"
                                            ref={passwordInput}
                                            placeholder="Masukkan kata sandi"
                                            autoComplete="current-password"
                                        />

                                        <InputError message={errors.password} />
                                    </div>

                                    <ConfirmationFooter className="gap-2">
                                        <ConfirmationClose asChild>
                                            <Button
                                                variant="secondary"
                                                onClick={() =>
                                                    resetAndClearErrors()
                                                }
                                            >
                                                Batal
                                            </Button>
                                        </ConfirmationClose>

                                        <Button
                                            variant="destructive"
                                            disabled={processing}
                                            asChild
                                        >
                                            <button
                                                type="submit"
                                                data-test="confirm-delete-user-button"
                                            >
                                                Hapus akun
                                            </button>
                                        </Button>
                                    </ConfirmationFooter>
                                </>
                            )}
                        </Form>
                    </ConfirmationContent>
                </ConfirmationModal>
            </div>
        </div>
    );
}
