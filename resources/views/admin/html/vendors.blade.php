@extends('admin.adminlayout.master')

@section('title', 'Vendor List | adminRevente')

@section('content')

    <div class="page-heading">
        <div class="page-heading-copy">
            <span class="page-icon">
                <i class="bi bi-shop" aria-hidden="true"></i>
            </span>
            <div>
                <p class="eyebrow mb-1">Management</p>
                <h1 class="h3 mb-1">Vendor List</h1>
                <p class="text-muted mb-0">Review vendor accounts and joined dates.</p>
            </div>
        </div>
        <div class="heading-actions">
            <a class="btn btn-outline-secondary btn-sm" href="#">
                <i class="bi bi-download" aria-hidden="true"></i> Export
            </a>
        </div>
    </div>

    <section class="panel mt-3">

        <div class="panel-header">
            <div>
                <h2 class="h5 mb-1 section-title">
                    <i class="bi bi-table" aria-hidden="true"></i>
                    <span>Vendors</span>
                </h2>
                <p class="text-muted mb-0">Search, review, and manage vendor accounts.</p>
            </div>
            <div class="d-flex flex-wrap gap-2">
                <input class="form-control form-control-sm table-search"
                       type="search"
                       placeholder="Search vendors"
                       data-table-search="vendorsTable"
                       aria-label="Search vendors">
            </div>
        </div>

        <div class="table-responsive">
            <table class="table align-middle mb-0" id="vendorsTable" data-searchable-table>
                <thead>
                <tr>
                    <th scope="col">Vendor</th>
                    <th scope="col">Joined</th>
                    <th scope="col" class="text-end">Action</th>
                </tr>
                </thead>
                <tbody>

                @forelse($vendors as $vendor)
                    <tr>
                        <td>
                            <div class="d-flex align-items-center gap-2">
                                <img class="avatar-img avatar-sm"
                                     src="{{ $vendor->user_profile_image ? asset($vendor->user_profile_image) : asset('assets/images/avatar/avatar.jpg') }}"
                                     alt="{{ $vendor->name }}">
                                <div>
                                    <p class="fw-semibold mb-0">{{ $vendor->name }}</p>
                                    <p class="text-muted small mb-0">{{ $vendor->email }}</p>
                                </div>
                            </div>
                        </td>
                        <td>{{ $vendor->created_at?->format('M d, Y') }}</td>
                        <td class="text-end">
                            <a class="btn btn-light btn-sm" href="{{ route('admin.users.show', $vendor->id) }}">View</a>
                        </td>
                    </tr>
                @empty
                    <tr>
                        <td colspan="3" class="text-center text-muted py-4">No vendors found.</td>
                    </tr>
                @endforelse

                </tbody>
            </table>
        </div>

        @if(method_exists($vendors, 'links'))
            <div class="d-flex flex-column flex-sm-row align-items-sm-center justify-content-between gap-3 mt-3">
                <p class="text-muted small mb-0">
                    Showing {{ $vendors->firstItem() }} to {{ $vendors->lastItem() }} of {{ $vendors->total() }} vendors
                </p>
                {{ $vendors->links() }}
            </div>
        @endif

    </section>

@endsection