@extends('pdf.layout', [
    'documentTitle' => $report['title'],
    'documentGeneratedAt' => $report['generated_at'],
    'documentGeneratedBy' => $report['generated_by'],
    'documentReference' => $report['store']['code'],
])

@section('content')
    @include('pdf.context', ['documentContext' => $report['context']])
    <table class="kpis"><tr>
        <td><div class="kpi-label">Total SKU Barang</div><div class="kpi-value">{{ number_format($report['summary']['total_items'], 0, ',', '.') }}</div></td>
        <td><div class="kpi-label">Total Stok Fisik</div><div class="kpi-value">{{ number_format($report['summary']['total_physical_qty'], 0, ',', '.') }}</div></td>
        <td><div class="kpi-label">Valuasi Aset</div><div class="kpi-value">Rp {{ number_format($report['summary']['total_valuation'], 0, ',', '.') }}</div></td>
        <td><div class="kpi-label">Stok Aman</div><div class="kpi-value">{{ $report['summary']['count_aman'] }} SKU</div></td>
        <td><div class="kpi-label">Di Bawah Standar</div><div class="kpi-value">{{ $report['summary']['count_menipis'] }} SKU</div></td>
        <td><div class="kpi-label">Stok Kritis / Habis</div><div class="kpi-value">{{ $report['summary']['count_kritis'] + $report['summary']['count_habis'] }} SKU</div></td>
    </tr></table>
    <table>
        <thead><tr>
            <th class="center">No</th><th>SKU</th><th>Nama Barang</th><th>Kategori</th><th class="center">Satuan</th>
            <th class="right">Stok Fisik</th><th class="right">Min</th><th class="right">Target</th>
            <th class="right">Standar Toko</th><th class="right">HPP</th><th class="right">Total Valuasi</th><th>Status</th>
        </tr></thead>
        <tbody>
        @forelse ($report['rows'] as $row)
            <tr>
                <td class="center">{{ $row['no'] }}</td><td>{{ $row['sku'] }}</td><td>{{ $row['name'] }}</td>
                <td>{{ $row['category_name'] }}</td><td class="center">{{ $row['unit_symbol'] }}</td>
                @foreach (['current_quantity', 'min_stock', 'target_stock', 'standard_quantity'] as $key)
                    <td class="right">{{ number_format($row[$key], 0, ',', '.') }}</td>
                @endforeach
                <td class="right">Rp {{ number_format($row['unit_cost'], 0, ',', '.') }}</td>
                <td class="right">Rp {{ number_format($row['total_value'], 0, ',', '.') }}</td>
                <td class="status status-{{ $row['status'] }}">{{ $row['status_label'] }}</td>
            </tr>
        @empty
            <tr><td colspan="12" class="empty">Tidak ada data inventaris yang sesuai dengan filter.</td></tr>
        @endforelse
        @if (count($report['rows']))
            <tr class="totals">
                <td colspan="5" class="right">Total Keseluruhan</td>
                <td class="right">{{ number_format($report['summary']['total_physical_qty'], 0, ',', '.') }}</td>
                <td colspan="4" class="center">{{ count($report['rows']) }} SKU</td>
                <td class="right">Rp {{ number_format($report['summary']['total_valuation'], 0, ',', '.') }}</td><td></td>
            </tr>
        @endif
        </tbody>
    </table>
    <div class="signatures">
        @foreach ($report['signatures'] as $role => $name)
            <div class="signature"><div class="signature-role">{{ $role }}</div><div class="signature-space"></div><div class="signature-name">{{ $name }}</div></div>
        @endforeach
    </div>
@endsection
