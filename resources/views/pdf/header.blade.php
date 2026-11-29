@php
    $logoFile = public_path('images/logo/nts-logo-light.png');
    $logoData = is_file($logoFile) ? 'data:image/png;base64,'.base64_encode(file_get_contents($logoFile)) : null;
@endphp
<header class="document-header">
    <table class="document-brand">
        <tr>
            @if ($logoData)
                <td class="document-logo"><img src="{{ $logoData }}" alt="PT. Napak Tilas Seni"></td>
            @endif
            <td>
                <div class="document-company">TULOLA</div>
                <div class="document-legal">PT. NAPAK TILAS SENI</div>
            </td>
            <td class="document-meta">
                <div>Waktu Cetak: {{ $documentGeneratedAt }}</div>
                <div>Dicetak Oleh: {{ $documentGeneratedBy }}</div>
                @if (!empty($documentReference))
                    <div>{{ $documentReference }}</div>
                @endif
            </td>
        </tr>
    </table>
    <h1 class="document-title">{{ $documentTitle }}</h1>
</header>
