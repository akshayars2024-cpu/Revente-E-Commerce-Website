@extends('admin.adminlayout.master')

@section('title', 'User Details | adminRevente')

@section('content')

    <div class="page-heading">
        <div class="page-heading-copy">
            <span class="page-icon">
                <i class="bi bi-person-badge" aria-hidden="true"></i>
            </span>
            <div>
                <p class="eyebrow mb-1">Management</p>
                <h1 class="h3 mb-1">User Details</h1>
                <p class="text-muted mb-0">Viewing profile for {{ $user->name }}</p>
            </div>
        </div>
        <div class="heading-actions">
            <button type="button" class="btn btn-primary btn-sm" data-bs-toggle="modal" data-bs-target="#editUserModal">
                <i class="bi bi-pencil-square" aria-hidden="true"></i> Edit
            </button>
            <a class="btn btn-outline-secondary btn-sm" href="{{ route('admin.users.index') }}">
                <i class="bi bi-arrow-left" aria-hidden="true"></i> Back to Users
            </a>
        </div>
    </div>

    <section class="row g-3">
        <div class="col-12 col-xl-8">

            <div class="panel">

                <div class="panel-header">
                    <div>
                        <h2 class="h5 mb-1 section-title">
                            <i class="bi bi-person" aria-hidden="true"></i>
                            <span>Profile Information</span>
                        </h2>
                        <p class="text-muted mb-0">Basic account details for this user.</p>
                    </div>
                </div>

                <div class="d-flex align-items-center gap-3 mb-4">
                    <img class="avatar-img avatar-lg"
                         src="{{ $user->user_profile_image ? asset($user->user_profile_image) : asset('assets/images/avatar/avatar.jpg') }}"
                         alt="{{ $user->name }}">
                    <div>
                        <h3 class="h5 mb-1">{{ $user->name }}</h3>
                        @if($user->user_type == 'VENDOR')
                            <span class="badge bg-info text-dark">Vendor</span>
                        @else
                            <span class="badge bg-light text-dark">User</span>
                        @endif
                    </div>
                </div>

                <div class="row g-3">

                    <div class="col-md-6">
                        <p class="text-muted small mb-1">Full Name</p>
                        <p class="fw-semibold">{{ $user->name }}</p>
                    </div>

                    <div class="col-md-6">
                        <p class="text-muted small mb-1">Phone Number</p>
                        <p class="fw-semibold">{{ $user->mobile ?? '—' }}</p>
                    </div>

                    <div class="col-md-6">
                        <p class="text-muted small mb-1">Email Address</p>
                        <p class="fw-semibold">{{ $user->email ?? '—' }}</p>
                    </div>

                    <div class="col-md-6">
                        <p class="text-muted small mb-1">Location</p>
                        <p class="fw-semibold">{{ $user->city ?? '—' }}</p>
                    </div>

                    <div class="col-md-6">
                        <p class="text-muted small mb-1">User Type</p>
                        <p class="fw-semibold">{{ ucfirst(strtolower($user->user_type)) }}</p>
                    </div>

                    <div class="col-md-6">
                        <p class="text-muted small mb-1">Joined</p>
                        <p class="fw-semibold">{{ $user->created_at?->format('M d, Y') }}</p>
                    </div>

                </div>

            </div>

        </div>
    </section>

    <!-- Edit User Modal -->
    <div class="modal fade" id="editUserModal" tabindex="-1" aria-hidden="true">
      <div class="modal-dialog modal-dialog-scrollable">
        <div class="modal-content">
          <div class="modal-header">
            <h5 class="modal-title"><i class="bi bi-pencil-square"></i> Edit User</h5>
            <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
          </div>

          <form id="editUserForm" action="{{ route('admin.users.update', $user->id) }}" method="POST">
            @csrf
            @method('PUT')
            <div class="modal-body" style="max-height: 65vh; overflow-y: auto;">

              <div class="mb-3">
                <label class="form-label">Full Name</label>
                <input type="text" name="name" class="form-control" value="{{ $user->name }}" required>
              </div>

              <div class="mb-3">
                <label class="form-label">Email</label>
                <input type="email" name="email" class="form-control" value="{{ $user->email }}" required>
              </div>

              <div class="mb-3">
                <label class="form-label">Phone Number</label>
                <input type="text" name="mobile" class="form-control" value="{{ $user->mobile }}" required>
              </div>

              <div class="mb-3">
                <label class="form-label">Location</label>
                <input type="text" name="city" class="form-control" value="{{ $user->city }}" required>
              </div>

            </div>
            <div class="modal-footer">
              <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">Cancel</button>
              <button type="submit" class="btn btn-primary" id="editUserSubmitBtn">
                <i class="bi bi-check-circle"></i> Save Changes
              </button>
            </div>
          </form>
        </div>
      </div>
    </div>

@endsection

@push('scripts')
<script>
document.getElementById('editUserForm').addEventListener('submit', function (e) {
    e.preventDefault();

    const form = e.target;
    const formData = new FormData(form);
    const submitBtn = document.getElementById('editUserSubmitBtn');
    submitBtn.disabled = true;
    submitBtn.innerHTML = 'Saving...';

    fetch(form.action, {
        method: 'POST',
        headers: {
            'X-CSRF-TOKEN': document.querySelector('input[name="_token"]').value,
            'Accept': 'application/json'
        },
        body: formData
    })
    .then(async res => {
        const data = await res.json();
        if (!res.ok) throw data;
        return data;
    })
    .then(data => {
        bootstrap.Modal.getInstance(document.getElementById('editUserModal')).hide();

        Swal.fire({
            icon: 'success',
            title: 'User Updated!',
            text: data.message,
            timer: 2000,
            showConfirmButton: false
        }).then(() => location.reload());
    })
    .catch(err => {
        let message = 'Something went wrong. Please check the form.';
        if (err.errors) {
            message = Object.values(err.errors).flat().join('\n');
        }
        Swal.fire({ icon: 'error', title: 'Failed', text: message });
    })
    .finally(() => {
        submitBtn.disabled = false;
        submitBtn.innerHTML = '<i class="bi bi-check-circle"></i> Save Changes';
    });
});
</script>
@endpush