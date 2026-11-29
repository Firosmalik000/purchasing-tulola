<table class="context">
    <tbody>
        @foreach ($documentContext as $label => $value)
            <tr><td class="context-label">{{ $label }}</td><td class="context-value">{{ $value }}</td></tr>
        @endforeach
    </tbody>
</table>
