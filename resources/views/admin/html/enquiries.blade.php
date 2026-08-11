@extends('admin.adminlayout.master')

@section('title', 'Enquiries | adminRevente')

@section('content')

    <h2 class="mb-4">Product Enquiries</h2>

    <div class="card">
        <div class="card-header">
            All Enquiries
        </div>

        <div class="card-body">
            <div class="table-responsive">
                <table class="table table-hover align-middle">
                    <thead>
                        <tr>
                            <th>#</th>
                            <th>User</th>
                            <th>Product</th>
                            <th>Vendor</th>
                            <th>Message</th>
                            <th>Status</th>
                            <th>Date</th>
                        </tr>
                    </thead>
                    <tbody>
                        @forelse($enquiries as $enquiry)
                            <tr>
                                <td>{{ $enquiry->id }}</td>
                                <td>{{ $enquiry->user->name ?? '—' }}</td>
                                <td>{{ $enquiry->product->product_name ?? '—' }}</td>
                                <td>{{ $enquiry->vendor->name ?? '—' }}</td>
                                <td>{{ Str::limit($enquiry->message, 60) }}</td>
                                <td>
                                    <select class="form-select form-select-sm status-select" data-id="{{ $enquiry->id }}" style="width: auto;">
                                        <option value="ENQUIRED" {{ $enquiry->status === 'ENQUIRED' ? 'selected' : '' }}>ENQUIRED</option>
                                        <option value="PROCESSING" {{ $enquiry->status === 'PROCESSING' ? 'selected' : '' }}>PROCESSING</option>
                                        <option value="CLOSED" {{ $enquiry->status === 'CLOSED' ? 'selected' : '' }}>CLOSED</option>
                                    </select>
                                </td>
                                <td>{{ $enquiry->created_at?->format('d-m-Y H:i') }}</td>
                            </tr>
                        @empty
                            <tr>
                                <td colspan="7" class="text-center text-muted">No enquiries found.</td>
                            </tr>
                        @endforelse
                    </tbody>
                </table>
            </div>

            <div class="mt-3">
                {{ $enquiries->links() }}
            </div>
        </div>
    </div>

@endsection

@push('scripts')
<script>
document.addEventListener('DOMContentLoaded', function () {
    document.querySelectorAll('.status-select').forEach(function (select) {
        select.addEventListener('change', function () {
            const id = this.dataset.id;
            const newStatus = this.value;

            fetch(`/admin/enquiries/${id}/status`, {
                method: 'PUT',
                headers: {
                    'Content-Type': 'application/json',
                    'X-CSRF-TOKEN': document.querySelector('meta[name="csrf-token"]').getAttribute('content'),
                    'Accept': 'application/json'
                },
                body: JSON.stringify({ status: newStatus })
            })
            .then(response => response.json())
            .then(data => {
                Swal.fire({
                    toast: true,
                    position: 'top-end',
                    icon: 'success',
                    title: data.message,
                    showConfirmButton: false,
                    timer: 2000,
                    timerProgressBar: true
                });
            })
            .catch(() => {
                Swal.fire({
                    toast: true,
                    position: 'top-end',
                    icon: 'error',
                    title: 'Failed to update status.',
                    showConfirmButton: false,
                    timer: 2500
                });
            });
        });
    });
});
</script>
@endpush