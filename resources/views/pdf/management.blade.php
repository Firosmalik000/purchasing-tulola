@extends('pdf.layout', [
    'documentTitle' => $report['title'],
    'documentGeneratedAt' => $report['generated_at'],
    'documentGeneratedBy' => $report['generated_by'],
    'documentReference' => $report['period'],
])

@section('content')
    @include('pdf.context', ['documentContext' => array_diff_key($report['context'], ['Periode' => true])])
    <table>
        <thead><tr>@foreach ($report['columns'] as $column)<th class="{{ $column['align'] }}">{{ $column['label'] }}</th>@endforeach</tr></thead>
        <tbody>
        @forelse ($report['rows'] as $row)
            <tr>
                @foreach ($report['columns'] as $column)
                    <td class="{{ $column['align'] }}">
                        @if ($column['format'] === 'currency' && is_numeric($row[$column['key']] ?? null))
                            Rp {{ number_format((int) $row[$column['key']], 0, ',', '.') }}
                        @elseif ($column['format'] === 'quantity' && is_numeric($row[$column['key']] ?? null))
                            {{ number_format((int) $row[$column['key']], 0, ',', '.') }}
                        @else
                            {{ $row[$column['key']] ?? '—' }}
                        @endif
                    </td>
                @endforeach
            </tr>
        @empty
            <tr><td class="empty" colspan="{{ max(count($report['columns']), 1) }}">Tidak ada data untuk filter ini.</td></tr>
        @endforelse
        </tbody>
    </table>
    @if (count($report['summary']))
        <table class="summary">
            @foreach ($report['summary'] as $item)
                <tr><td>{{ $item['label'] }}</td><td class="right">{{ $item['format'] === 'currency' ? 'Rp '.number_format((int) $item['value'], 0, ',', '.') : $item['value'] }}</td></tr>
            @endforeach
        </table>
    @endif
    @if (count($report['signatures']))
        <div class="signatures">
            @foreach ($report['signatures'] as $label => $name)
                <div class="signature"><div class="signature-role">{{ $label }}</div><div class="signature-space"></div><div class="signature-name">{{ $name }}</div></div>
            @endforeach
        </div>
    @endif
@endsection
