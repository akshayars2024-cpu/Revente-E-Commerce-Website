@extends('admin.adminlayout.master')

@section('title', 'Product List | adminRevente')

@section('content')

    <div class="page-heading">
        <div class="page-heading-copy">
            <span class="page-icon">
                <i class="bi bi-box-seam" aria-hidden="true"></i>
            </span>
            <div>
                <p class="eyebrow mb-1">Management</p>
                <h1 class="h3 mb-1">Product List</h1>
                <p class="text-muted mb-0">Browse all listed products, pricing, and descriptions.</p>
            </div>
        </div>
        <div class="heading-actions">
            <button type="button" class="btn btn-primary btn-sm" data-bs-toggle="modal" data-bs-target="#addProductModal">
                <i class="bi bi-plus-circle"></i> Add Product
            </button>
        </div>
    </div>

    <section class="panel mt-3">

        <div class="panel-header">
            <div>
                <h2 class="h5 mb-1 section-title">
                    <i class="bi bi-table" aria-hidden="true"></i>
                    <span>Products</span>
                </h2>
                <p class="text-muted mb-0">All active product listings.</p>
            </div>
        </div>

        <div class="table-responsive">
            <table class="table align-middle mb-0" id="productsTable">
                <thead>
                <tr>
                    <th scope="col">Image</th>
                    <th scope="col">Product Name</th>
                    <th scope="col">Price</th>
                    <th scope="col">Description</th>
                    <th scope="col" class="text-end">Action</th>
                </tr>
                </thead>
                <tbody>

                @forelse($products as $product)
                    <tr>
                        <td>
                            @php
                                $imgPath = $product->images->first()->product_images ?? null;
                                $imgUrl = asset('assets/images/avatar/avatar.jpg');

                                if ($imgPath) {
                                    $imgPath = str_replace('storage/app/public/', 'storage/', $imgPath);

                                    if (str_starts_with($imgPath, 'storage/') || str_starts_with($imgPath, 'img/')) {
                                        $imgUrl = asset($imgPath);
                                    } else {
                                        $imgUrl = asset('img/uploads/product_lists/' . $imgPath);
                                    }
                                }
                            @endphp
                            <img class="avatar-img avatar-sm" src="{{ $imgUrl }}" alt="{{ $product->product_name }}" style="object-fit: cover;">
                        </td>
                        <td class="fw-semibold">{{ $product->product_name }}</td>
                        <td>₹{{ number_format($product->price, 2) }}</td>
                        <td class="text-muted small">{{ \Illuminate\Support\Str::limit($product->description, 80) }}</td>
                        <td class="text-end">
                            <a href="{{ route('admin.products.edit', $product->id) }}" class="btn btn-light btn-sm">
                                <i class="bi bi-pencil-square"></i> Edit
                            </a>
                        </td>
                    </tr>
                @empty
                    <tr>
                        <td colspan="5" class="text-center text-muted py-4">No products found.</td>
                    </tr>
                @endforelse

                </tbody>
            </table>
        </div>

        @if(method_exists($products, 'links'))
            <div class="d-flex flex-column flex-sm-row align-items-sm-center justify-content-between gap-3 mt-3">
                <p class="text-muted small mb-0">
                    Showing {{ $products->firstItem() }} to {{ $products->lastItem() }} of {{ $products->total() }} products
                </p>
                {{ $products->links() }}
            </div>
        @endif

    </section>

    <!-- Add Product Modal -->
    <div class="modal fade" id="addProductModal" tabindex="-1" aria-hidden="true">
      <div class="modal-dialog modal-lg modal-dialog-scrollable">
        <div class="modal-content">
          <div class="modal-header">
            <h5 class="modal-title"><i class="bi bi-box-seam"></i> Add Product</h5>
            <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
          </div>

          <form id="addProductForm" action="{{ route('admin.products.store') }}" method="POST" enctype="multipart/form-data">
            @csrf
            <div class="modal-body" style="max-height: 65vh; overflow-y: auto;">
              <div class="row g-3">
                <div class="col-12 col-md-6">
  <label class="form-label">Product Name</label>
  <input type="text" name="product_name" class="form-control" required>
</div>
<div class="col-12 col-md-6">
  <label class="form-label">Category</label>
  <select name="category_id" class="form-select" required>
    <option value="" selected disabled>Select a category</option>
    @foreach($categories as $cat)
      <option value="{{ $cat->id }}">{{ $cat->category_name }}</option>
    @endforeach
  </select>
</div>
        
                <div class="col-12 col-md-6">
                  <label class="form-label">Price</label>
                  <input type="number" step="0.01" name="price" class="form-control" required>
                </div>
                <div class="col-12 col-md-6">
                  <label class="form-label">Model</label>
                  <input type="text" name="model" class="form-control" required>
                </div>
                <div class="col-12 col-md-6">
                  <label class="form-label">Make</label>
                  <input type="text" name="make" class="form-control" required>
                </div>
                <div class="col-12 col-md-6">
                  <label class="form-label">Location</label>
                  <input type="text" name="location" class="form-control" required>
                </div>
                <div class="col-12 col-md-6">
                  <label class="form-label">Type</label>
                  <input type="text" name="type" class="form-control" required>
                </div>
                <div class="col-12">
                  <label class="form-label">Product Description</label>
                  <textarea name="description" class="form-control" rows="3" required></textarea>
                </div>
                <div class="col-12">
                  <label class="form-label">Product Images</label>
                  <input type="file" name="images[]" class="form-control" multiple accept="image/*">
                </div>
              </div>
            </div>
            <div class="modal-footer">
              <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">Cancel</button>
              <button type="submit" class="btn btn-primary" id="addProductSubmitBtn">
                <i class="bi bi-plus-circle"></i> Add Product
              </button>
            </div>
          </form>
        </div>
      </div>
    </div>

@endsection

@push('scripts')
<script>
document.getElementById('addProductForm').addEventListener('submit', function (e) {
    e.preventDefault();

    const form = e.target;
    const formData = new FormData(form);
    const submitBtn = document.getElementById('addProductSubmitBtn');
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
        const modalEl = document.getElementById('addProductModal');
        bootstrap.Modal.getInstance(modalEl).hide();
        form.reset();

        Swal.fire({
            icon: 'success',
            title: 'Product Added!',
            text: data.message || 'Product has been added successfully.',
            timer: 2000,
            showConfirmButton: false
        }).then(() => {
            location.reload();
        });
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
        submitBtn.innerHTML = '<i class="bi bi-plus-circle"></i> Add Product';
    });
});
</script>
@endpush