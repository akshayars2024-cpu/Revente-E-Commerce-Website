@extends('admin.adminlayout.master')

@section('title', 'Admin Settings | adminRevente')

@section('content')

    <div class="page-heading">
        <div class="page-heading-copy">
            <span class="page-icon"><i class="bi bi-gear" aria-hidden="true"></i></span>
            <div>
                <p class="eyebrow mb-1">General Settings</p>
                <h1 class="h3 mb-1">Admin Settings</h1>
                <p class="text-muted mb-0">Company and contact information.</p>
            </div>
        </div>
    </div>

    <section class="row g-3">
        <div class="col-12 col-xl-8">
            <form class="panel" method="POST" action="{{ route('admin.settings.admin.update') }}">
                @csrf
                @method('PUT')

                <div class="row g-3">

                    <div class="col-md-6">
                        <label class="form-label">Company Name</label>
                        <input class="form-control" name="company_name" value="{{ old('company_name', $settings->company_name) }}" required>
                    </div>

                    <div class="col-md-6">
                        <label class="form-label">Email</label>
                        <input class="form-control" type="email" name="email" value="{{ old('email', $settings->email) }}" required>
                    </div>

                    <div class="col-md-6">
                        <label class="form-label">Mobile</label>
                        <input class="form-control" name="mobile" value="{{ old('mobile', $settings->mobile) }}" required>
                    </div>

                    <div class="col-md-6">
                        <label class="form-label">WhatsApp Number</label>
                        <input class="form-control" name="whatsapp_no" value="{{ old('whatsapp_no', $settings->whatsapp_no) }}">
                    </div>

                    <div class="col-12">
                        <label class="form-label">Address</label>
                        <textarea class="form-control" name="address" rows="2">{{ old('address', $settings->address) }}</textarea>
                    </div>

                    <div class="col-md-6">
                        <label class="form-label">Instagram Link</label>
                        <input class="form-control" name="instagram_link" value="{{ old('instagram_link', $settings->instagram_link) }}">
                    </div>

                    <div class="col-md-6">
                        <label class="form-label">Facebook Link</label>
                        <input class="form-control" name="facebook_link" value="{{ old('facebook_link', $settings->facebook_link) }}">
                    </div>

                    <div class="col-md-6">
                        <label class="form-label">YouTube Link</label>
                        <input class="form-control" name="youtube_link" value="{{ old('youtube_link', $settings->youtube_link) }}">
                    </div>

                    <div class="col-md-6">
                        <label class="form-label">Twitter Link</label>
                        <input class="form-control" name="twitter_link" value="{{ old('twitter_link', $settings->twitter_link) }}">
                    </div>

                </div>

                <div class="d-flex justify-content-end mt-4">
                    <button class="btn btn-primary" type="submit">Save Changes</button>
                </div>

            </form>
        </div>
    </section>

@endsection