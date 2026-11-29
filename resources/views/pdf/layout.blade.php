<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>{{ $documentTitle }} — Tulola</title>
    <style>
        @page { size: A4 {{ $orientation ?? 'landscape' }}; margin: 38mm 12mm 18mm; }
        * { box-sizing: border-box; }
        body { margin: 0; color: #1f2937; background: #fff; font: 8pt/1.4 DejaVu Sans, Arial, sans-serif; }
        .document-header { position: fixed; top: -29mm; left: 0; right: 0; height: 24mm; border-bottom: 1.5pt solid #4c1d95; }
        .document-brand { width: 100%; border: 0; }
        .document-brand td { border: 0; padding: 0; vertical-align: middle; }
        .document-logo { width: 14mm; padding-right: 3mm !important; }
        .document-logo img { width: 11mm; height: auto; }
        .document-company { color: #4c1d95; font-size: 13pt; font-weight: bold; letter-spacing: 0.4pt; }
        .document-legal { color: #64748b; font-size: 7pt; }
        .document-meta { width: 42%; text-align: right; color: #64748b; font-size: 7pt; }
        .document-title { margin: 3mm 0 0; color: #1e1b4b; font-size: 11pt; font-weight: bold; line-height: 1.3; }
        .document-footer { position: fixed; bottom: -10mm; left: 0; right: 0; height: 7mm; border-top: 0.5pt solid #cbd5e1; padding-top: 2mm; font-size: 7pt; color: #64748b; }
        .document-footer-label { margin-right: 33mm; }
        .toolbar { margin: 0 0 5mm; text-align: right; }
        .toolbar button, .toolbar a { display: inline-block; background: #4c1d95; color: white; border: 0; border-radius: 4px; padding: 7px 12px; font: inherit; text-decoration: none; cursor: pointer; }
        table { width: 100%; border-collapse: collapse; }
        th, td { border: 0.5pt solid #dbe1e8; padding: 5px 6px; vertical-align: top; overflow-wrap: break-word; }
        th { background: #312e81; color: white; text-align: left; font-size: 7pt; }
        thead { display: table-header-group; }
        tbody tr:nth-child(even) { background: #f8fafc; }
        tr { page-break-inside: avoid; }
        .right { text-align: right; }
        .center { text-align: center; }
        .muted { color: #64748b; font-size: 7pt; }
        .context { margin-bottom: 5mm; }
        .context td { border: 0; padding: 0 0 2mm; background: #fff; }
        .context .context-label { width: 34mm; padding-right: 3mm; color: #64748b; font-size: 7pt; }
        .context-value { font-weight: bold; }
        .empty { text-align: center; color: #64748b; padding: 8mm; }
        .summary { width: 85mm; margin: 4mm 0 0 auto; page-break-inside: avoid; }
        .summary td:first-child { font-weight: bold; }
        .totals td { background: #eef2ff; font-weight: bold; border-top: 1pt solid #312e81; }
        .signatures { display: table; table-layout: fixed; width: 100%; margin-top: 8mm; page-break-inside: avoid; }
        .signature { display: table-cell; width: 33.333%; padding: 0 4mm; text-align: center; vertical-align: top; }
        .signature-role { font-weight: bold; color: #475569; }
        .signature-space { height: 16mm; }
        .signature-name { border-top: 0.5pt solid #94a3b8; padding-top: 2mm; }
        .notes { margin-top: 5mm; padding: 3mm; border: 0.5pt solid #dbe1e8; }
        .notes-content { white-space: pre-line; }
        .kpis { margin-bottom: 5mm; table-layout: fixed; }
        .kpis td { background: #f8fafc; text-align: center; padding: 3mm 1mm; }
        .kpi-label { color: #64748b; font-size: 7pt; }
        .kpi-value { color: #4c1d95; font-size: 10pt; font-weight: bold; }
        .status { font-weight: bold; }
        .status-AMAN { color: #15803d; }
        .status-MENIPIS, .status-KRITIS { color: #92400e; }
        .status-HABIS { color: #b91c1c; }
        @if ($print)
        @media screen {
            body { max-width: {{ ($orientation ?? 'landscape') === 'portrait' ? '186mm' : '273mm' }}; margin: 8mm auto; padding: 0 4mm; display: flex; flex-direction: column; }
            .document-header, .document-footer { position: static; height: auto; padding-bottom: 3mm; margin-bottom: 5mm; }
            .toolbar { order: 1; }
            main { order: 2; }
            .document-footer { margin-top: 8mm; order: 3; }
        }
        @endif
        @media print { .toolbar { display: none; } * { print-color-adjust: exact; -webkit-print-color-adjust: exact; } }
    </style>
</head>
<body>
    @include('pdf.header')
    @include('pdf.footer')
    @if ($print)
        <div class="toolbar"><button type="button" onclick="window.print()">Cetak Lembar</button></div>
    @endif
    <main>@yield('content')</main>
    @if ($print && ($autoPrint ?? false))
        <script>window.addEventListener('load', function () { window.print(); });</script>
    @endif
</body>
</html>
