@extends('admin.adminlayout.master')

@section('title', 'Add User | adminRevente')

@section('content')

    <div class="page-heading">
        <div class="page-heading-copy">
            <span class="page-icon">
                <i class="bi bi-person-plus" aria-hidden="true"></i>
            </span>
            <div>
                <p class="eyebrow mb-1">Management</p>
                <h1 class="h3 mb-1">Add User</h1>
                <p class="text-muted mb-0">Create a new user account</p>
            </div>
        </div>
        <div class="heading-actions">
            <a class="btn btn-outline-secondary btn-sm" href="{{ route('admin.users.index') }}">
                <i class="bi bi-arrow-left" aria-hidden="true"></i> Back to Users
            </a>
        </div>
    </div>

    <section class="row g-3">
        <div class="col-12 col-xl-8">

            <form class="panel needs-validation" method="POST" action="{{ route('admin.users.store') }}" novalidate>
                @csrf

                <div class="panel-header">
                    <div>
                        <h2 class="h5 mb-1 section-title">
                            <i class="bi bi-person-plus" aria-hidden="true"></i>
                            <span>User Information</span>
                        </h2>
                        <p class="text-muted mb-0">Create a user account with validated fields.</p>
                    </div>
                </div>

                <div class="row g-3">

                    <div class="col-md-6">
                        <label class="form-label" for="firstName">First name</label>
                        <input class="form-control @error('first_name') is-invalid @enderror"
                               id="firstName"
                               name="first_name"
                               type="text"
                               value="{{ old('first_name') }}"
                               required>
                        @error('first_name')
                            <div class="invalid-feedback">{{ $message }}</div>
                        @else
                            <div class="invalid-feedback">First name is required.</div>
                        @enderror
                    </div>

                    <div class="col-md-6">
                        <label class="form-label" for="location">Location</label>
                        <input class="form-control @error('location') is-invalid @enderror"
                               id="location"
                               name="location"
                               type="text"
                               value="{{ old('location') }}"
                               required>
                        @error('location')
                            <div class="invalid-feedback">{{ $message }}</div>
                        @else
                            <div class="invalid-feedback">Location is required.</div>
                        @enderror
                    </div>

                    <div class="col-md-6">
                        <label class="form-label" for="email">Email</label>
                        <input class="form-control @error('email') is-invalid @enderror"
                               id="email"
                               name="email"
                               type="email"
                               value="{{ old('email') }}"
                               required>
                        @error('email')
                            <div class="invalid-feedback">{{ $message }}</div>
                        @else
                            <div class="invalid-feedback">Enter a valid email.</div>
                        @enderror
                    </div>

                    <div class="col-md-6">
                        <label class="form-label" for="phone">Phone</label>
                        <input class="form-control @error('phone') is-invalid @enderror"
                               id="phone"
                               name="phone"
                               type="tel"
                               value="{{ old('phone') }}"
                               required>
                        @error('phone')
                            <div class="invalid-feedback">{{ $message }}</div>
                        @else
                            <div class="invalid-feedback">Phone number is required.</div>
                        @enderror
                    </div>

                </div>

                <div class="d-flex flex-wrap justify-content-end gap-2 mt-4">
                    <a class="btn btn-outline-secondary" href="{{ route('admin.users.index') }}">Cancel</a>
                    <button class="btn btn-primary" type="submit">
                        <i class="bi bi-person-check" aria-hidden="true"></i> Create User
                    </button>
                </div>

            </form>

        </div>
    </section>

@endsection