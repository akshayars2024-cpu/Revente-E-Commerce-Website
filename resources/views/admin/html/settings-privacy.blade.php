@extends('admin.adminlayout.master')

@section('title', 'Privacy Policy | adminRevente')

@section('content')

    <div class="page-heading">
        <div class="page-heading-copy">
            <span class="page-icon">
                <i class="bi bi-shield-check" aria-hidden="true"></i>
            </span>
            <div>
                <p class="eyebrow mb-1">General Settings</p>
                <h1 class="h3 mb-1">Privacy Policy</h1>
                <p class="text-muted mb-0">Manage the privacy policy shown to users.</p>
            </div>
        </div>
    </div>

    @if(session('status'))
        <div class="alert alert-success">{{ session('status') }}</div>
    @endif

    <section class="row g-3">
        <div class="col-12 col-xl-8">
            <form class="panel" method="POST" action="{{ route('admin.settings.privacy.update') }}">
                @csrf
                @method('PUT')

                <label class="form-label">Privacy Policy Content</label>
                <textarea id="privacyEditor"
                          class="@error('privacy_policy') is-invalid @enderror"
                          name="privacy_policy"
                          rows="15">{{ old('privacy_policy', $settings->privacy_policy) }}</textarea>
                @error('privacy_policy')
                    <div class="invalid-feedback">{{ $message }}</div>
                @enderror

                <div class="d-flex justify-content-end mt-4">
                    <button class="btn btn-primary" type="submit">Save Changes</button>
                </div>

            </form>
        </div>
    </section>

@endsection

@push('styles')
<style>
    .ck.ck-editor__editable {
        background-color: #ffffff !important;
        color: #212529 !important;
        min-height: 300px;
    }
    .ck.ck-toolbar {
        background-color: #f8f9fa !important;
    }
    .ck.ck-content h1,
    .ck.ck-content h2,
    .ck.ck-content h3,
    .ck.ck-content p,
    .ck.ck-content li {
        color: #212529 !important;
    }
</style>
@endpush

@push('scripts')
<script src="https://cdn.ckeditor.com/ckeditor5/41.4.2/classic/ckeditor.js"></script>
<script>
    ClassicEditor
        .create(document.querySelector('#privacyEditor'))
        .catch(error => console.error(error));
</script>
@endpush