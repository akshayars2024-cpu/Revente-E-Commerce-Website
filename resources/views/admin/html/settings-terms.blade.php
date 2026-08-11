@extends('admin.adminlayout.master')

@section('title', 'Terms and Conditions | adminRevente')

@section('content')

    <div class="page-heading">
        <div class="page-heading-copy">
            <span class="page-icon">
                <i class="bi bi-file-earmark-text" aria-hidden="true"></i>
            </span>
            <div>
                <p class="eyebrow mb-1">General Settings</p>
                <h1 class="h3 mb-1">Terms and Conditions</h1>
                <p class="text-muted mb-0">Manage the terms and conditions shown to users.</p>
            </div>
        </div>
    </div>

    @if(session('status'))
        <div class="alert alert-success">{{ session('status') }}</div>
    @endif

    <section class="row g-3">
        <div class="col-12 col-xl-8">
            <form class="panel" method="POST" action="{{ route('admin.settings.terms.update') }}">
                @csrf
                @method('PUT')

                <label class="form-label">Terms and Conditions Content</label>
                <textarea id="termsEditor"
                          class="@error('terms_conditions') is-invalid @enderror"
                          name="terms_conditions"
                          rows="15">{{ old('terms_conditions', $settings->terms_conditions) }}</textarea>
                @error('terms_conditions')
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
        .create(document.querySelector('#termsEditor'))
        .catch(error => console.error(error));
</script>
@endpush