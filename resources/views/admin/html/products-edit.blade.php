@extends('admin.adminlayout.master')

@section('title', 'Edit Product | adminRevente')

@section('content')

    <div class="page-heading">
        <div class="page-heading-copy">
            <span class="page-icon">
                <i class="bi bi-pencil-square" aria-hidden="true"></i>
            </span>
            <div>
                <p class="eyebrow mb-1">Management</p>
                <h1 class="h3 mb-1">Edit Product</h1>
                <p class="text-muted mb-0">Update product details below.</p>
            </div>
        </div>
    </div>

    <section class="panel mt-3">
        <form action="{{ route('admin.products.update', $product->id) }}" method="POST" enctype="multipart/form-data">
            @csrf
            @method('PUT')

            <div class="row g-3">
                <div class="col-12 col-md-6">
                    <label class="form-label">Product Name</label>
                    <input type="text" name="product_name" class="form-control"
                           value="{{ old('product_name', $product->product_name) }}" required>
                </div>

<div class="col-12 col-md-6">
    <label class="form-label">Category</label>
<select name="category_id" class="form-select" required>
    <option value="" disabled>Select a category</option>
    @foreach($categories as $cat)
        <option value="{{ $cat->id }}"
            {{ old('category_id', $product->category_id) == $cat->id ? 'selected' : '' }}>
            {{ $cat->category_name }}
        </option>
    @endforeach
</select>
</div>

                <div class="col-12 col-md-6">
                    <label class="form-label">Price</label>
                    <input type="number" step="0.01" name="price" class="form-control"
                           value="{{ old('price', $product->price) }}" required>
                </div>

                <div class="col-12 col-md-6">
                    <label class="form-label">Model</label>
                    <input type="text" name="model" class="form-control"
                           value="{{ old('model', $product->model) }}" required>
                </div>

                <div class="col-12 col-md-6">
                    <label class="form-label">Make</label>
                    <input type="text" name="make" class="form-control"
                           value="{{ old('make', $product->make) }}" required>
                </div>

                <div class="col-12 col-md-6">
                    <label class="form-label">Location</label>
                    <input type="text" name="location" class="form-control"
                           value="{{ old('location', $product->location) }}" required>
                </div>

                <div class="col-12 col-md-6">
                    <label class="form-label">Type</label>
                    <input type="text" name="type" class="form-control"
                           value="{{ old('type', $product->type) }}" required>
                </div>

                <div class="col-12">
                    <label class="form-label">Description</label>
                    <textarea name="description" class="form-control" rows="4" required>{{ old('description', $product->description) }}</textarea>
                </div>

                <!-- Existing Images -->
                <div class="col-12">
                    <label class="form-label">Current Images</label>
                    <div class="d-flex flex-wrap gap-3">
                        @forelse($product->images as $image)
                            <div class="position-relative" style="width:100px;">
                                <img src="{{ asset($image->product_images) }}"
                                     style="width:100px;height:100px;object-fit:cover;border-radius:8px;">
                                <button type="button"
                                        class="btn btn-danger btn-sm position-absolute top-0 end-0 delete-image-btn"
                                        style="transform: translate(30%, -30%); border-radius:50%; padding:2px 7px;"
                                        data-image-id="{{ $image->id }}">
                                    <i class="bi bi-x"></i>
                                </button>
                            </div>
                        @empty
                            <p class="text-muted small">No images uploaded yet.</p>
                        @endforelse
                    </div>
                </div>

                <!-- Add New Images -->
                <div class="col-12">
                    <label class="form-label">Add New Images</label>
                    <input type="file" name="images[]" class="form-control" multiple accept="image/*">
                </div>
            </div>

            <div class="mt-4">
                <button type="submit" class="btn btn-primary">
                    <i class="bi bi-check-circle"></i> Save Changes
                </button>
                <a href="{{ route('admin.products.index') }}" class="btn btn-outline-secondary">Cancel</a>
            </div>
        </form>
    </section>

@endsection

@push('scripts')
<script>
document.querySelectorAll('.delete-image-btn').forEach(btn => {
    btn.addEventListener('click', function () {
        const imageId = this.dataset.imageId;
        const imageBox = this.closest('.position-relative');

        Swal.fire({
            title: 'Delete this image?',
            icon: 'warning',
            showCancelButton: true,
            confirmButtonText: 'Yes, delete it',
        }).then((result) => {
            if (result.isConfirmed) {
                fetch(`/admin/products/images/${imageId}`, {
                    method: 'DELETE',
                    headers: {
                        'X-CSRF-TOKEN': '{{ csrf_token() }}',
                        'Accept': 'application/json'
                    }
                })
                .then(res => res.json())
                .then(data => {
                    imageBox.remove();
                    Swal.fire({ icon: 'success', title: 'Image deleted', timer: 1200, showConfirmButton: false });
                })
                .catch(() => {
                    Swal.fire({ icon: 'error', title: 'Failed to delete image' });
                });
            }
        });
    });
});
</script>
@endpush