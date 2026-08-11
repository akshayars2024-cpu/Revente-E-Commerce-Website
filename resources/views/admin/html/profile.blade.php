@extends('admin.adminlayout.master')

@section('title', 'My Profile | adminRevente')

@section('content')

    <nav aria-label="breadcrumb" class="mb-3">
        <ol class="breadcrumb mb-0">
            <li class="breadcrumb-item"><a href="{{ route('dashboard') }}">Home</a></li>
            <li class="breadcrumb-item active" aria-current="page">User Profile</li>
        </ol>
    </nav>

    <div class="page-heading">
        <div class="page-heading-copy">
            <span class="page-icon">
                <i class="bi bi-person-badge" aria-hidden="true"></i>
            </span>
            <div>
                <p class="eyebrow mb-1">Account</p>
                <h1 class="h3 mb-1">{{ strtoupper($user->name ?? 'Admin') }}</h1>
                <p class="text-muted mb-0">
                    Mobile: {{ $user->mobile ?? '—' }} &nbsp;|&nbsp; Email: {{ $user->email ?? '—' }}
                </p>
            </div>
        </div>
    </div>

    <section class="row g-3">
        <div class="col-12 col-xl-8">

            <div class="panel">

                <ul class="nav nav-tabs mb-3" role="tablist">
                    <li class="nav-item" role="presentation">
                        <button class="nav-link active" id="profile-tab" data-bs-toggle="tab" data-bs-target="#profile-pane" type="button" role="tab">
                            Change Profile
                        </button>
                    </li>
                    <li class="nav-item" role="presentation">
                        <button class="nav-link" id="password-tab" data-bs-toggle="tab" data-bs-target="#password-pane" type="button" role="tab">
                            Change Password
                        </button>
                    </li>
                </ul>

                <div class="tab-content">

                    <!-- Change Profile -->
                    <div class="tab-pane fade show active" id="profile-pane" role="tabpanel">

@if(session('status'))
    <script>
        document.addEventListener('DOMContentLoaded', function () {
            Swal.fire({
                toast: true,
                position: 'top-end',
                icon: 'success',
                title: @json(session('status')),
                showConfirmButton: false,
                timer: 2500,
                timerProgressBar: true
            });
        });
    </script>
@endif

@if($errors->any())
    <script>
        document.addEventListener('DOMContentLoaded', function () {
            Swal.fire({
                toast: true,
                position: 'top-end',
                icon: 'error',
                title: @json($errors->first()),
                showConfirmButton: false,
                timer: 3000,
                timerProgressBar: true
            });
        });
    </script>
@endif
<form method="POST" action="{{ route('admin.profile.update') }}" enctype="multipart/form-data">
    @csrf
    @method('PUT')

    <div class="row g-3">

<div class="col-12">
    <label class="form-label">Profile Photo</label>
    <div class="d-flex align-items-center gap-3 mb-2">
        <img src="{{ $user->user_profile_image ? asset($user->user_profile_image) : asset('assets/images/avatar/avatar-fallback.jpg') }}"
             alt="{{ $user->name }}"
             style="width: 64px; height: 64px; border-radius: 50%; object-fit: cover;">
        <input type="file" name="profile_photo" class="form-control" accept="image/*" style="max-width: 300px;">
    </div>
    <small class="text-muted">Leave empty to keep the current photo.</small>
</div>     

        <div class="col-md-6">
            <label class="form-label" for="name">Name</label>
            <input class="form-control @error('name') is-invalid @enderror"
                   id="name"
                   name="name"
                   type="text"
                   value="{{ old('name', $user->name) }}"
                   required>
            @error('name')
                <div class="invalid-feedback">{{ $message }}</div>
            @enderror
        </div>

        <div class="col-md-6">
            <label class="form-label" for="mobile">Mobile</label>
            <input class="form-control @error('mobile') is-invalid @enderror"
                   id="mobile"
                   name="mobile"
                   type="tel"
                   value="{{ old('mobile', $user->mobile) }}"
                   required>
            @error('mobile')
                <div class="invalid-feedback">{{ $message }}</div>
            @enderror
        </div>

    </div>

    <div class="d-flex justify-content-end mt-4">
        <button class="btn btn-primary" type="submit">
            <i class="bi bi-check2-circle" aria-hidden="true"></i> Save Changes
        </button>
    </div>

</form>

                    </div>

                    <!-- Change Password -->
                    <div class="tab-pane fade" id="password-pane" role="tabpanel">

                        <form method="POST" action="{{ route('admin.profile.password') }}">
                            @csrf
                            @method('PUT')

                            <div class="row g-3">

                                <div class="col-md-12">
                                    <label class="form-label" for="current_password">Current Password</label>
                                    <input class="form-control @error('current_password') is-invalid @enderror"
                                           id="current_password"
                                           name="current_password"
                                           type="password"
                                           required>
                                    @error('current_password')
                                        <div class="invalid-feedback">{{ $message }}</div>
                                    @enderror
                                </div>

                                <div class="col-md-6">
                                    <label class="form-label" for="new_password">New Password</label>
                                    <input class="form-control @error('new_password') is-invalid @enderror"
                                           id="new_password"
                                           name="new_password"
                                           type="password"
                                           required>
                                    @error('new_password')
                                        <div class="invalid-feedback">{{ $message }}</div>
                                    @enderror
                                </div>

                                <div class="col-md-6">
                                    <label class="form-label" for="new_password_confirmation">Confirm New Password</label>
                                    <input class="form-control"
                                           id="new_password_confirmation"
                                           name="new_password_confirmation"
                                           type="password"
                                           required>
                                </div>

                            </div>

                            <div class="d-flex justify-content-end mt-4">
                                <button class="btn btn-primary" type="submit">
                                    <i class="bi bi-shield-lock" aria-hidden="true"></i> Update Password
                                </button>
                            </div>

                        </form>

                    </div>

                </div>

            </div>

        </div>
    </section>

@endsection