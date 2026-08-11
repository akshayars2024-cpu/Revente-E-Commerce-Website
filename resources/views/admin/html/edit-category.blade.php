@extends('admin.adminlayout.master')

@section('title', 'Edit Category | adminRevente')

@section('content')

    <div class="page-heading">
        <div class="page-heading-copy">
            <span class="page-icon">
                <i class="bi bi-grid-3x3-gap" aria-hidden="true"></i>
            </span>
            <div>
                <p class="eyebrow mb-1">Management</p>
                <h1 class="h3 mb-1">Edit Category</h1>
                <p class="text-muted mb-0">Update category details and image.</p>
            </div>
        </div>
        <div class="heading-actions">
            <a class="btn btn-outline-secondary btn-sm" href="{{ route('admin.categories.index') }}">
                <i class="bi bi-arrow-left" aria-hidden="true"></i> Back to Categories
            </a>
        </div>
    </div>

    <section class="row g-3">
        <div class="col-12 col-xl-8">

            <form class="panel needs-validation"
                  method="POST"
                  action="{{ route('admin.categories.update', $category->id) }}"
                  enctype="multipart/form-data"
                  novalidate>
                @csrf

                <div class="panel-header">
                    <div>
                        <h2 class="h5 mb-1 section-title">
                            <i class="bi bi-pencil-square" aria-hidden="true"></i>
                            <span>Category Information</span>
                        </h2>
                        <p class="text-muted mb-0">Editing "{{ $category->category_name }}"</p>
                    </div>
                </div>

                <div class="row g-3">

                    <div class="col-12">
                        <label class="form-label" for="category_name">Category Name</label>
                        <input class="form-control @error('category_name') is-invalid @enderror"
                               id="category_name"
                               name="category_name"
                               type="text"
                               value="{{ old('category_name', $category->category_name) }}"
                               required>
                        @error('category_name')
                            <div class="invalid-feedback">{{ $message }}</div>
                        @enderror
                    </div>

                    <div class="col-md-6">
                        <label class="form-label" for="category_position">Position</label>
                        <input class="form-control @error('category_position') is-invalid @enderror"
                               id="category_position"
                               name="category_position"
                               type="number"
                               value="{{ old('category_position', $category->category_position) }}">
                        @error('category_position')
                            <div class="invalid-feedback">{{ $message }}</div>
                        @enderror
                    </div>

                    <div class="col-md-6">
                        <label class="form-label" for="is_display">Status</label>
                        <select class="form-select @error('is_display') is-invalid @enderror"
                                id="is_display"
                                name="is_display"
                                required>
                            <option value="YES" {{ old('is_display', $category->is_display) == 'YES' ? 'selected' : '' }}>Active</option>
                            <option value="NO" {{ old('is_display', $category->is_display) == 'NO' ? 'selected' : '' }}>Hidden</option>
                        </select>
                        @error('is_display')
                            <div class="invalid-feedback">{{ $message }}</div>
                        @enderror
                    </div>

                    <div class="col-12">
                        <label class="form-label" for="category_image">Category Image</label>
                        <div class="mb-2">
                            <img src="{{ asset('img/uploads/categories/'.$category->category_image) }}"
                                 alt="{{ $category->category_name }}"
                                 style="max-width: 200px; border-radius: 8px;">
                        </div>
                        <input class="form-control @error('category_image') is-invalid @enderror"
                               id="category_image"
                               name="category_image"
                               type="file"
                               accept="image/*">
                        <div class="form-text">Leave empty to keep the current image.</div>
                        @error('category_image')
                            <div class="invalid-feedback">{{ $message }}</div>
                        @enderror
                    </div>

                </div>

                <div class="d-flex flex-wrap justify-content-end gap-2 mt-4">
                    <a class="btn btn-outline-secondary" href="{{ route('admin.categories.index') }}">Cancel</a>
                    <button class="btn btn-primary" type="submit">
                        <i class="bi bi-check2-circle" aria-hidden="true"></i> Save Changes
                    </button>
                </div>

            </form>

        </div>
    </section>

@endsection