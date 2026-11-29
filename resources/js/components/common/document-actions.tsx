import { Button } from '@/components/ui/button';
import { DropdownMenu, DropdownMenuContent, DropdownMenuItem, DropdownMenuTrigger } from '@/components/ui/dropdown-menu';
import { ChevronDown, FileDown, FileSpreadsheet, FileText, Printer } from 'lucide-react';

type Props = {
    printUrl: string;
    pdfUrl: string;
    excelUrl?: string;
    pdfNewTab?: boolean;
};

export function DocumentActions({ printUrl, pdfUrl, excelUrl, pdfNewTab = false }: Props) {
    return (
        <DropdownMenu>
            <DropdownMenuTrigger asChild>
                <Button type="button" variant="outline" size="sm">
                    <FileText className="size-4" />
                    Dokumen
                    <ChevronDown className="size-3.5 text-muted-foreground" />
                </Button>
            </DropdownMenuTrigger>
            <DropdownMenuContent align="end">
                <DropdownMenuItem asChild>
                    <a href={printUrl} target="_blank" rel="noopener noreferrer">
                        <Printer className="size-4" />Cetak
                    </a>
                </DropdownMenuItem>
                <DropdownMenuItem asChild>
                    <a href={pdfUrl} target={pdfNewTab ? '_blank' : undefined} rel={pdfNewTab ? 'noopener noreferrer' : undefined}>
                        <FileDown className="size-4" />Unduh PDF
                    </a>
                </DropdownMenuItem>
                {excelUrl && (
                    <DropdownMenuItem asChild>
                        <a href={excelUrl}><FileSpreadsheet className="size-4" />Unduh Excel</a>
                    </DropdownMenuItem>
                )}
            </DropdownMenuContent>
        </DropdownMenu>
    );
}
