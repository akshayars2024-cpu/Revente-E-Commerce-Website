@extends('admin.adminlayout.master')

@section('title', 'Banners | adminRevente')

@section('content')

    <div class="page-heading">
        <div class="page-heading-copy">
            <span class="page-icon">
                <i class="bi bi-images" aria-hidden="true"></i>
            </span>
            <div>
                <p class="eyebrow mb-1">Management</p>
                <h1 class="h3 mb-1">Banners</h1>
                <p class="text-muted mb-0">Manage homepage banners shown on web and app.</p>
            </div>
        
        </div>
            <div class="heading-actions">
        <button type="button" class="btn btn-primary btn-sm" data-bs-toggle="modal" data-bs-target="#addBannerModal">
            <i class="bi bi-plus-lg"></i>
        </button>
    </div>
    </div>

    <section class="panel mt-3">

        <div class="panel-header">
            <div>
                <h2 class="h5 mb-1 section-title">
                    <i class="bi bi-table" aria-hidden="true"></i>
                    <span>Banner List</span>
                </h2>
                <p class="text-muted mb-0">All banners currently configured.</p>
            </div>
        </div>

<div class="table-responsive">
    <table class="table align-middle mb-0" id="bannersTable">
        <thead>
        <tr>
            <th scope="col">Title</th>
            <th scope="col">Description</th>
            <th scope="col">Banner</th>
            <th scope="col">Position</th>
            <th scope="col">Status</th>
            <th scope="col" class="text-end">Action</th>
        </tr>
        </thead>
        <tbody>

        @forelse($banners as $banner)
            <tr>
                <td class="fw-semibold">{{ $banner->title }}</td>
                <td class="text-muted small">{{ \Illuminate\Support\Str::limit($banner->banner_desc, 60) }}</td>
<td>
    <img class="avatar-img avatar-sm"
         src="{{ asset('img/uploads/banners/'.$banner->banner_image) }}"
         alt="{{ $banner->title }}"
         style="object-fit: cover;">
</td>
                <td>{{ $banner->position ?? '—' }}</td>
                <td>
                    @if($banner->is_display == 'YES')
                        <span class="badge text-bg-success">Active</span>
                    @else
                        <span class="badge text-bg-secondary">Hidden</span>
                    @endif
                </td>
                <td class="text-end">
                    <a class="btn btn-light btn-sm" href="{{ route('admin.banners.edit', $banner->id) }}">Edit</a>
                </td>
            </tr>
        @empty
            <tr>
                <td colspan="6" class="text-center text-muted py-4">No banners found.</td>
            </tr>
        @endforelse

        </tbody>
    </table>
</div>

    </section>

<div class="modal fade" id="addBannerModal" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog modal-dialog-scrollable">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title"><i class="bi bi-images"></i> Add New Banner</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>

      <form id="addBannerForm" action="{{ route('admin.banners.store') }}" method="POST" enctype="multipart/form-data">
        @csrf
        <div class="modal-body" style="max-height: 65vh; overflow-y: auto;">

          <div class="mb-3">
            <label class="form-label">Title</label>
            <input type="text" name="title" class="form-control" required>
          </div>

          <div class="mb-3">
            <label class="form-label">Description</label>
            <textarea name="banner_desc" class="form-control" rows="3" required></textarea>
          </div>

          <div class="mb-3">
            <label class="form-label">Position</label>
            <input type="number" name="position" class="form-control" required>
          </div>

          <div class="mb-3">
            <label class="form-label">Upload Banner Image</label>
            <input type="file" name="banner_image" class="form-control" accept="image/jpeg,image/png" required>
            <small class="text-muted">JPG or PNG, under 1MB, max 1920x1080px.</small>
          </div>

        </div>
        <div class="modal-footer">
          <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">Cancel</button>
          <button type="submit" class="btn btn-primary" id="addBannerSubmitBtn">
            <i class="bi bi-plus-circle"></i> Add Banner
          </button>
        </div>
      </form>
    </div>
  </div>
</div>

@push('scripts')
<script>
document.getElementById('addBannerForm').addEventListener('submit', function (e) {
    e.preventDefault();

    const form = e.target;
    const formData = new FormData(form);
    const submitBtn = document.getElementById('addBannerSubmitBtn');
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
        bootstrap.Modal.getInstance(document.getElementById('addBannerModal')).hide();
        form.reset();

        Swal.fire({
            icon: 'success',
            title: 'Banner Added!',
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
        submitBtn.innerHTML = '<i class="bi bi-plus-circle"></i> Add Banner';
    });
});
</script>
@endpush

@endsection