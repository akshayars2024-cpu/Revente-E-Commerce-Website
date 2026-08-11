@extends('admin.adminlayout.master')

@section('title', 'Edit Banner | adminRevente')

@section('content')

    <div class="page-heading">
        <div class="page-heading-copy">
            <span class="page-icon">
                <i class="bi bi-images" aria-hidden="true"></i>
            </span>
            <div>
                <p class="eyebrow mb-1">Management</p>
                <h1 class="h3 mb-1">Edit Banner</h1>
                <p class="text-muted mb-0">Update banner details.</p>
            </div>
        </div>
        <div class="heading-actions">
            <a class="btn btn-outline-secondary btn-sm" href="{{ route('admin.banners.index') }}">
                <i class="bi bi-arrow-left" aria-hidden="true"></i> Back to Banners
            </a>
        </div>
    </div>

    <section class="row g-3">
        <div class="col-12 col-xl-8">

            <form class="panel needs-validation"
                  method="POST"
                  action="{{ route('admin.banners.update', $banner->id) }}"
                  enctype="multipart/form-data"
                  novalidate>
                @csrf

                <div class="panel-header">
                    <div>
                        <h2 class="h5 mb-1 section-title">
                            <i class="bi bi-pencil-square" aria-hidden="true"></i>
                            <span>Banner Information</span>
                        </h2>
                        <p class="text-muted mb-0">Editing "{{ $banner->title }}"</p>
                    </div>
                </div>

                <div class="row g-3">

                    <div class="col-12">
                        <label class="form-label" for="title">Title</label>
                        <input class="form-control @error('title') is-invalid @enderror"
                               id="title"
                               name="title"
                               type="text"
                               value="{{ old('title', $banner->title) }}"
                               required>
                        @error('title')
                            <div class="invalid-feedback">{{ $message }}</div>
                        @enderror
                    </div>

                    <div class="col-12">
                        <label class="form-label" for="banner_desc">Description</label>
                        <textarea class="form-control @error('banner_desc') is-invalid @enderror"
                                  id="banner_desc"
                                  name="banner_desc"
                                  rows="3">{{ old('banner_desc', $banner->banner_desc) }}</textarea>
                        @error('banner_desc')
                            <div class="invalid-feedback">{{ $message }}</div>
                        @enderror
                    </div>

                    <div class="col-md-6">
                        <label class="form-label" for="position">Position</label>
                        <input class="form-control @error('position') is-invalid @enderror"
                               id="position"
                               name="position"
                               type="number"
                               value="{{ old('position', $banner->position) }}">
                        @error('position')
                            <div class="invalid-feedback">{{ $message }}</div>
                        @enderror
                    </div>

                    <div class="col-md-6">
                        <label class="form-label" for="is_display">Status</label>
                        <select class="form-select @error('is_display') is-invalid @enderror"
                                id="is_display"
                                name="is_display"
                                required>
                            <option value="YES" {{ old('is_display', $banner->is_display) == 'YES' ? 'selected' : '' }}>Active</option>
                            <option value="NO" {{ old('is_display', $banner->is_display) == 'NO' ? 'selected' : '' }}>Hidden</option>
                        </select>
                        @error('is_display')
                            <div class="invalid-feedback">{{ $message }}</div>
                        @enderror
                    </div>

<div class="col-12">
                        <label class="form-label" for="banner_image">Banner Image</label>
<div class="mb-2">
    <img src="{{ asset('img/uploads/banners/'.$banner->banner_image) }}"
         alt="{{ $banner->title }}"
         style="max-width: 200px; border-radius: 8px;">
</div>
                        <input class="form-control @error('banner_image') is-invalid @enderror"
                               id="banner_image"
                               name="banner_image"
                               type="file"
                               accept="image/*">
                        <div class="form-text">Leave empty to keep the current image.</div>
                        @error('banner_image')
                            <div class="invalid-feedback">{{ $message }}</div>
                        @enderror
                    </div>

                    <div class="col-12">
                        <label class="form-label" for="banner_video">Banner Video</label>

                        @if($banner->banner_video)
                            <div class="mb-2">
                                <video src="{{ asset('img/uploads/banners/'.$banner->banner_video) }}"
                                       style="max-width: 280px; border-radius: 8px;"
                                       controls
                                       muted></video>
                                <p class="text-muted small mb-0 mt-1">
                                    Current video: {{ $banner->banner_video }}
                                </p>
                            </div>
                        @else
                            <p class="text-muted small">No video currently uploaded for this banner.</p>
                        @endif

                        <input class="form-control @error('banner_video') is-invalid @enderror"
                               id="banner_video"
                               name="banner_video"
                               type="file"
                               accept="video/mp4">
                        <div class="form-text">MP4 format only, under 20MB. Leave empty to keep the current video.</div>
                        @error('banner_video')
                            <div class="invalid-feedback">{{ $message }}</div>
                        @enderror
                    </div>

                </div>
                <div class="d-flex flex-wrap justify-content-end gap-2 mt-4">
                    <a class="btn btn-outline-secondary" href="{{ route('admin.banners.index') }}">Cancel</a>
                    <button class="btn btn-primary" type="submit">
                        <i class="bi bi-check2-circle" aria-hidden="true"></i> Save Changes
                    </button>
                </div>

            </form>

        </div>
    </section>

@endsection