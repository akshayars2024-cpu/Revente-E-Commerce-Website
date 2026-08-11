@extends('admin.adminlayout.master')

@section('title', 'Categories | adminRevente')

@section('content')

    <div class="page-heading">
        <div class="page-heading-copy">
            <span class="page-icon">
                <i class="bi bi-grid-3x3-gap" aria-hidden="true"></i>
            </span>
            <div>
                <p class="eyebrow mb-1">Management</p>
                <h1 class="h3 mb-1">Categories</h1>
                <p class="text-muted mb-0">Manage product categories.</p>
            </div>
                <div class="heading-actions">
        <button type="button" class="btn btn-primary btn-sm" data-bs-toggle="modal" data-bs-target="#addCategoryModal">
            <i class="bi bi-plus-lg"></i>
        </button>
    </div>
        </div>
    </div>

    <section class="panel mt-3">

        <div class="panel-header">
            <div>
                <h2 class="h5 mb-1 section-title">
                    <i class="bi bi-table" aria-hidden="true"></i>
                    <span>Category List</span>
                </h2>
                <p class="text-muted mb-0">All categories currently configured.</p>
            </div>
        </div>

        <div class="table-responsive">
            <table class="table align-middle mb-0" id="categoriesTable">
                <thead>
                <tr>
                    <th scope="col">#</th>
                    <th scope="col">Image</th>
                    <th scope="col">Category Name</th>
                    <th scope="col">Position</th>
                    <th scope="col">Status</th>
                    <th scope="col" class="text-end">Action</th>
                </tr>
                </thead>
<tbody>

@forelse($categories as $index => $category)
    <tr>
        <td>{{ $index + 1 }}</td>
        <td>
            <img class="avatar-img avatar-sm"
                 src="{{ asset('img/uploads/categories/'.$category->category_image) }}"
                 alt="{{ $category->category_name }}"
                 style="object-fit: cover;">
        </td>
        <td class="fw-semibold">{{ $category->category_name }}</td>
        <td>{{ $category->category_position ?? '—' }}</td>
        <td>
            @if($category->is_display == 'YES')
                <span class="badge text-bg-success">Active</span>
            @else
                <span class="badge text-bg-secondary">Hidden</span>
            @endif
        </td>
        <td class="text-end">
            <a class="btn btn-light btn-sm" href="{{ route('admin.categories.edit', $category->id) }}">Edit</a>
        </td>
    </tr>
@empty
    <tr>
        <td colspan="6" class="text-center text-muted py-4">No categories found.</td>
    </tr>
@endforelse

</tbody>
            </table>
        </div>

    </section>

<div class="modal fade" id="addCategoryModal" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog modal-dialog-scrollable">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title"><i class="bi bi-grid-3x3-gap"></i> Add New Category</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>

      <form id="addCategoryForm" action="{{ route('admin.categories.store') }}" method="POST" enctype="multipart/form-data">
        @csrf
        <div class="modal-body" style="max-height: 65vh; overflow-y: auto;">

          <div class="mb-3">
            <label class="form-label">Add New Category</label>
            <input type="text" name="category_name" class="form-control" required>
          </div>

          <div class="mb-3">
            <label class="form-label">Category Position</label>
            <input type="number" name="category_position" class="form-control" required>
          </div>

<div class="mb-3">
    <label class="form-label">Upload Image</label>
    <input type="file" name="category_image" class="form-control" accept="image/jpeg,image/png">
    <small class="text-muted">
        Optional — JPG or PNG. Leave empty if not needed.
    </small>
</div>

        </div>
        <div class="modal-footer">
          <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">Cancel</button>
          <button type="submit" class="btn btn-primary" id="addCategorySubmitBtn">
            <i class="bi bi-plus-circle"></i> Add Category
          </button>
        </div>
      </form>
    </div>
  </div>
</div>

@push('scripts')
<script>
document.getElementById('addCategoryForm').addEventListener('submit', function (e) {
    e.preventDefault();

    const form = e.target;
    const formData = new FormData(form);
    const submitBtn = document.getElementById('addCategorySubmitBtn');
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
        bootstrap.Modal.getInstance(document.getElementById('addCategoryModal')).hide();
        form.reset();

        Swal.fire({
            icon: 'success',
            title: 'Category Added!',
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
        submitBtn.innerHTML = '<i class="bi bi-plus-circle"></i> Add Category';
    });
});
</script>
@endpush

@endsection