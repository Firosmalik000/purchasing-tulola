@extends('pdf.layout', [
    'documentTitle' => 'Surat Order Internal',
    'documentGeneratedAt' => $order['printed_at'],
    'documentGeneratedBy' => $order['printed_by'],
    'documentReference' => $order['number'],
    'orientation' => 'portrait',
])

@section('content')
    @include('pdf.context', ['documentContext' => [
        'Nomor Order' => $order['number'],
        'Status' => $order['status_label'],
        'Toko Tujuan' => $order['target_store_name'],
        'Nomor Permintaan (PR)' => $order['request_number'],
        'Tanggal Order' => $order['order_date'],
        'Target Tiba di Toko' => $order['expected_date'],
        'Dibuat Oleh' => $order['creator_name'],
    ]])
    <table>
        <thead><tr>
            <th class="center">No</th><th>SKU</th><th>Nama Barang</th><th>Tipe</th><th class="right">Dipesan</th>
            <th class="center">Satuan</th><th class="right">Diterima</th><th>Status</th>
        </tr></thead>
        <tbody>
        @forelse ($order['items'] as $item)
            <tr>
                <td class="center">{{ $item['no'] }}</td><td>{{ $item['sku'] }}</td>
                <td>{{ $item['name'] }}<div class="muted">{{ $item['category'] }}</div></td>
                <td>{{ $item['type_label'] }}</td><td class="right">{{ number_format($item['quantity'], 0, ',', '.') }}</td>
                <td class="center">{{ $item['unit'] }}</td><td class="right">{{ number_format($item['received_quantity'], 0, ',', '.') }}</td>
                <td>{{ $item['status_label'] }}</td>
            </tr>
        @empty
            <tr><td colspan="8" class="empty">Tidak ada item dalam order internal ini.</td></tr>
        @endforelse
            <tr class="totals">
                <td colspan="4" class="right">Total Keseluruhan ({{ $order['total_items'] }} Jenis Item)</td>
                <td class="right">{{ number_format($order['total_ordered'], 0, ',', '.') }}</td><td></td>
                <td class="right">{{ number_format($order['total_received'], 0, ',', '.') }}</td><td></td>
            </tr>
        </tbody>
    </table>
    @if (!empty($order['notes']))
        <div class="notes"><strong>Catatan Pengiriman</strong><div class="notes-content">{{ $order['notes'] }}</div></div>
    @endif
    <div class="signatures">
        @foreach ([
            'Dibuat Oleh' => $order['creator_name'],
            'Diserahkan / Ekspedisi' => '( ........................................ )',
            'Diterima Oleh' => '( ........................................ )',
        ] as $role => $name)
            <div class="signature"><div class="signature-role">{{ $role }}</div><div class="signature-space"></div><div class="signature-name">{{ $name }}</div><div class="muted">Tgl: {{ $loop->first ? $order['order_date_raw'] : '.................................' }}</div></div>
        @endforeach
    </div>
@endsection
