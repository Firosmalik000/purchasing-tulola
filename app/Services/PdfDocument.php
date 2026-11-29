<?php

namespace App\Services;

use Dompdf\Dompdf;
use Dompdf\Options;

class PdfDocument
{
    /**
     * @param  view-string  $view
     * @param  array<string, mixed>  $data
     */
    public function render(string $view, array $data, string $orientation = 'landscape'): string
    {
        $options = new Options;
        $options->set('defaultFont', 'DejaVu Sans');
        $options->set('isRemoteEnabled', false);
        $options->set('defaultMediaType', 'print');
        $pdf = new Dompdf($options);
        $pdf->setPaper('A4', $orientation);
        $pdf->loadHtml(view($view, array_merge($data, ['print' => false]))->render());
        $pdf->render();

        $canvas = $pdf->getCanvas();
        $font = $pdf->getFontMetrics()->getFont('DejaVu Sans');
        $canvas->page_text($canvas->get_width() - 112, $canvas->get_height() - 43,
            'Halaman {PAGE_NUM} / {PAGE_COUNT}', $font, 7, [0.39, 0.45, 0.55]);

        return $pdf->output();
    }
}
