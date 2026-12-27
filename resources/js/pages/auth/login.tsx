import { Form, Head, Link, usePage } from '@inertiajs/react';
import { ArrowLeft, CheckCircle2, ShieldAlert } from 'lucide-react';
import InputError from '@/components/input-error';
import PasswordInput from '@/components/password-input';
import TextLink from '@/components/text-link';
import { Button } from '@/components/ui/button';
import { Checkbox } from '@/components/ui/checkbox';
import { Input } from '@/components/ui/input';
import { Label } from '@/components/ui/label';
import { Spinner } from '@/components/ui/spinner';
import { home } from '@/routes';
import { store } from '@/routes/login';
import { request } from '@/routes/password';

type Props = {
    status?: string;
    canResetPassword: boolean;
};

export default function Login({ status, canResetPassword }: Props) {
    const page = usePage();
    const flashSuccess = (page.props as { flash?: { success?: string } }).flash
        ?.success;
    const flashError = (page.props as { flash?: { error?: string } }).flash
        ?.error;
    const alertMessage = status || flashSuccess;

    return (
        <div className="relative isolate flex min-h-dvh flex-col items-center justify-center overflow-hidden bg-background px-4 py-10 text-foreground selection:bg-primary/20 selection:text-primary">
            <Head title="Masuk — Portal Purchasing Tulola" />

            <div className="welcome-ambient" aria-hidden="true" />

            <div className="welcome-content w-full max-w-[400px]">
                <main className="overflow-hidden rounded-2xl border border-border/75 bg-card/88 shadow-xl shadow-slate-950/5 backdrop-blur-md dark:border-border/60 dark:bg-card/80 dark:shadow-black/35">
                    <div
                        className="h-px w-full bg-gradient-to-r from-transparent via-[#C5A059]/60 to-transparent"
                        aria-hidden="true"
                    />

                    <div className="p-7 sm:p-9">
                        <div className="flex flex-col items-center text-center">
                            <Link
                                href={home()}
                                className="group flex flex-col items-center gap-2.5 transition-opacity hover:opacity-85 focus-visible:rounded-md focus-visible:ring-2 focus-visible:ring-ring focus-visible:outline-none"
                            >
                                <img
                                    src="/images/logo/nts-logo-gold.svg"
                                    alt="PT. Napak Tilas Seni"
                                    width={56}
                                    height={39}
                                    className="h-auto w-14 transition-transform duration-300 motion-safe:group-hover:scale-[1.03]"
                                />
                                <span className="text-xs font-semibold tracking-[0.28em] text-foreground">
                                    TULOLA
                                </span>
                            </Link>

                            <div
                                className="my-5 h-px w-12 bg-gradient-to-r from-transparent via-[#C5A059]/45 to-transparent"
                                aria-hidden="true"
                            />

                            <h1 className="text-xl font-semibold tracking-tight text-foreground">
                                Selamat datang kembali
                            </h1>
                            <p className="mt-1 text-sm text-muted-foreground">
                                Masuk ke portal purchasing Tulola
                            </p>
                        </div>

                        {alertMessage && (
                            <div
                                role="status"
                                className="mt-5 flex items-start gap-2.5 rounded-lg border border-emerald-500/20 bg-emerald-500/10 p-3 text-xs font-medium text-emerald-800 dark:text-emerald-300"
                            >
                                <CheckCircle2 className="mt-0.5 size-4 shrink-0 text-emerald-600 dark:text-emerald-400" />
                                <span className="leading-snug">
                                    {alertMessage}
                                </span>
                            </div>
                        )}

                        {flashError && (
                            <div
                                role="alert"
                                className="mt-5 flex items-start gap-2.5 rounded-lg border border-destructive/20 bg-destructive/10 p-3 text-xs font-medium text-destructive"
                            >
                                <ShieldAlert className="mt-0.5 size-4 shrink-0" />
                                <span className="leading-snug">
                                    {flashError}
                                </span>
                            </div>
                        )}

                        <Form
                            {...store.form()}
                            resetOnSuccess={['password']}
                            className="mt-6 space-y-4"
                        >
                            {({ processing, errors }) => (
                                <>
                                    <div className="space-y-1.5">
                                        <Label
                                            htmlFor="email"
                                            className="text-xs font-medium text-foreground/90"
                                        >
                                            Email
                                        </Label>
                                        <Input
                                            id="email"
                                            type="email"
                                            name="email"
                                            required
                                            autoFocus
                                            tabIndex={1}
                                            autoComplete="email"
                                            placeholder="nama@contoh.com"
                                            className="h-10 bg-background/70 transition-colors focus-visible:bg-background"
                                        />
                                        <InputError message={errors.email} />
                                    </div>

                                    <div className="space-y-1.5">
                                        <div className="flex items-center justify-between gap-2">
                                            <Label
                                                htmlFor="password"
                                                className="text-xs font-medium text-foreground/90"
                                            >
                                                Kata sandi
                                            </Label>
                                            {canResetPassword && (
                                                <TextLink
                                                    href={request()}
                                                    className="text-xs font-medium text-muted-foreground transition-colors hover:text-primary"
                                                    tabIndex={5}
                                                >
                                                    Lupa kata sandi?
                                                </TextLink>
                                            )}
                                        </div>
                                        <PasswordInput
                                            id="password"
                                            name="password"
                                            required
                                            tabIndex={2}
                                            autoComplete="current-password"
                                            placeholder="Masukkan kata sandi"
                                            className="h-10 bg-background/70 transition-colors focus-visible:bg-background"
                                        />
                                        <InputError message={errors.password} />
                                    </div>

                                    <div className="flex items-center gap-2 pt-0.5">
                                        <Checkbox
                                            id="remember"
                                            name="remember"
                                            tabIndex={3}
                                        />
                                        <Label
                                            htmlFor="remember"
                                            className="cursor-pointer text-xs font-normal text-muted-foreground select-none"
                                        >
                                            Ingat saya
                                        </Label>
                                    </div>

                                    <Button
                                        type="submit"
                                        className="mt-1 h-10 w-full rounded-lg font-medium shadow-sm shadow-primary/20 transition-all hover:shadow-md hover:shadow-primary/25"
                                        tabIndex={4}
                                        disabled={processing}
                                        data-test="login-button"
                                    >
                                        {processing ? (
                                            <>
                                                <Spinner />
                                                <span>Memproses...</span>
                                            </>
                                        ) : (
                                            'Masuk'
                                        )}
                                    </Button>
                                </>
                            )}
                        </Form>
                    </div>
                </main>

                <footer className="mt-5 flex items-center justify-between gap-4 px-1 text-xs text-muted-foreground">
                    <Link
                        href={home()}
                        className="inline-flex items-center gap-1.5 transition-colors hover:text-foreground"
                    >
                        <ArrowLeft className="size-3.5" aria-hidden="true" />
                        <span>Beranda</span>
                    </Link>
                    <span>&copy; {new Date().getFullYear()} PT. Napak Tilas Seni</span>
                </footer>
            </div>
        </div>
    );
}
