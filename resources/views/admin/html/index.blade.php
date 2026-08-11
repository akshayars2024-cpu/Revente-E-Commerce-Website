@extends('admin.adminlayout.master')

@section('title', 'Dashboard')

@section('content')

    <h2 class="mb-4">Dashboard</h2>

<div class="row">
    <div class="col-md-3">
        <a href="{{ route('admin.products.index') }}" class="text-decoration-none text-reset">
            <div class="card shadow-sm">
                <div class="card-body">
                    <h6>Total Products Listed</h6>
                    <h2>{{ $metrics['productsCount'] }}</h2>
                </div>
            </div>
        </a>
    </div>

    <div class="col-md-3">
        <a href="{{ route('admin.vendors.index') }}" class="text-decoration-none text-reset">
            <div class="card shadow-sm">
                <div class="card-body">
                    <h6>Vendors</h6>
                    <h2>{{ $metrics['vendorsCount'] }}</h2>
                </div>
            </div>
        </a>
    </div>

    <div class="col-md-3">
        <a href="{{ route('admin.users.index') }}" class="text-decoration-none text-reset">
            <div class="card shadow-sm">
                <div class="card-body">
                    <h6>Users</h6>
                    <h2>{{ $metrics['usersCount'] }}</h2>
                </div>
            </div>
        </a>
    </div>

<div class="col-md-3">
    <a href="{{ route('admin.enquiries.index') }}" class="text-decoration-none text-reset">
        <div class="card shadow-sm">
            <div class="card-body">
                <h6>Enquiries</h6>
                <h2>{{ $metrics['enquiriesCount'] }}</h2>
            </div>
        </div>
    </a>
</div>

    <!-- Latest Users -->
    <div class="card mt-4">

        <div class="card-header">
            Latest Users
        </div>

        <div class="card-body">
            <div class="row g-3">

                @forelse($users as $user)
                    <div class="col-6 col-md-3 text-center">
                        <img src="{{ $user->user_profile_image ? asset($user->user_profile_image) : asset('assets/images/avatar/avatar.jpg') }}"
                             alt="{{ $user->name }}"
                             style="width: 64px; height: 64px; border-radius: 50%; object-fit: cover;">
                        <p class="mb-0 mt-2 fw-semibold">{{ $user->name }}</p>
                        <small class="text-muted">{{ $user->created_at?->format('d-m-Y') }}</small>
                    </div>
                @empty
                    <p class="text-muted text-center">No users found.</p>
                @endforelse

            </div>
        </div>

        <div class="card-footer text-center">
            <a href="{{ route('admin.users.index') }}">View All Users</a>
        </div>

    </div>

    <!-- Latest Vendors -->
    <div class="card mt-4">

        <div class="card-header">
            Latest Vendors
        </div>

        <div class="card-body">
            <div class="row g-3">

                @forelse($vendors as $vendor)
                    <div class="col-6 col-md-3 text-center">
                        <img src="{{ $vendor->user_profile_image ? asset($vendor->user_profile_image) : asset('assets/images/avatar/avatar.jpg') }}"
                             alt="{{ $vendor->name }}"
                             style="width: 64px; height: 64px; border-radius: 50%; object-fit: cover;">
                        <p class="mb-0 mt-2 fw-semibold">{{ $vendor->name }}</p>
                        <small class="text-muted">{{ $vendor->created_at?->format('d-m-Y') }}</small>
                    </div>
                @empty
                    <p class="text-muted text-center">No vendors found.</p>
                @endforelse

            </div>
        </div>

        <div class="card-footer text-center">
            <a href="{{ route('admin.users.index') }}">View All Vendors</a>
        </div>

    </div>

@endsection