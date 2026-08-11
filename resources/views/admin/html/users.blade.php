@extends('admin.adminlayout.master')

@section('title', 'User List | adminRevente')

@section('content')

    <div class="page-heading">
        <div class="page-heading-copy">
            <span class="page-icon">
                <i class="bi bi-people" aria-hidden="true"></i>
            </span>
            <div>
                <p class="eyebrow mb-1">Management</p>
                <h1 class="h3 mb-1">User List</h1>
                <p class="text-muted mb-0">Review accounts and joined dates.</p>
            </div>
        </div>
        <div class="heading-actions">
            <a class="btn btn-outline-secondary btn-sm" href="#">
                <i class="bi bi-download" aria-hidden="true"></i> Export
            </a>
            <a class="btn btn-primary btn-sm" href="{{ route('admin.users.create') }}">
                <i class="bi bi-person-plus" aria-hidden="true"></i> Add User
            </a>
        </div>
    </div>

    <section class="panel mt-3">

        <div class="panel-header">
            <div>
                <h2 class="h5 mb-1 section-title">
                    <i class="bi bi-table" aria-hidden="true"></i>
                    <span>Users</span>
                </h2>
                <p class="text-muted mb-0">Search, review, and manage user accounts.</p>
            </div>
            <div class="d-flex flex-wrap gap-2">
                <input class="form-control form-control-sm table-search"
                       type="search"
                       placeholder="Search users"
                       data-table-search="usersTable"
                       aria-label="Search users">
            </div>
        </div>

        <div class="table-responsive">
            <table class="table align-middle mb-0" id="usersTable" data-searchable-table>
                <thead>
                <tr>
                    <th scope="col">User</th>
                    <th scope="col">Joined</th>
                    <th scope="col" class="text-end">Action</th>
                </tr>
                </thead>
                <tbody>

                @forelse($users as $user)
                    <tr>
                        <td>
                            <div class="d-flex align-items-center gap-2">
                                <img class="avatar-img avatar-sm"
                                     src="{{ $user->user_profile_image ? asset($user->user_profile_image) : asset('assets/images/avatar/avatar.jpg') }}"
                                     alt="{{ $user->name }}">
                                <div>
                                    <p class="fw-semibold mb-0">{{ $user->name }}</p>
                                    <p class="text-muted small mb-0">{{ $user->email }}</p>
                                </div>
                            </div>
                        </td>
                        <td>{{ $user->created_at?->format('M d, Y') }}</td>
                        <td class="text-end">
                            <a class="btn btn-light btn-sm" href="{{ route('admin.users.show', $user->id) }}">View</a>
                        </td>
                    </tr>
                @empty
                    <tr>
                        <td colspan="3" class="text-center text-muted py-4">No users found.</td>
                    </tr>
                @endforelse

                </tbody>
            </table>
        </div>

        @if(method_exists($users, 'links'))
            <div class="d-flex flex-column flex-sm-row align-items-sm-center justify-content-between gap-3 mt-3">
                <p class="text-muted small mb-0">
                    Showing {{ $users->firstItem() }} to {{ $users->lastItem() }} of {{ $users->total() }} users
                </p>
                {{ $users->links() }}
            </div>
        @endif

    </section>

@endsection