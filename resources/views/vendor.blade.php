@extends('layout.master')

@section('title', 'Become a Vendor')

@section('content')
<div class="rv-vendor-page">
    <h1 class="rv-vendor-heading">Become a Vendor</h1>

    <form method="POST" action="{{ url('/become-vendor') }}" class="rv-vendor-form">
        @csrf
        <div class="rv-vendor-grid">
            <div class="rv-vendor-field">
                <label>Seller Name</label>
                <input type="text" name="seller_name" placeholder="Enter Here" value="{{ old('seller_name') }}">
            </div>

            <div class="rv-vendor-field">
                <label>Company Name</label>
                <input type="text" name="company_name" placeholder="Enter Here" value="{{ old('company_name') }}">
            </div>

            <div class="rv-vendor-field">
                <label>Company Address</label>
                <input type="text" name="company_address" placeholder="Enter Here" value="{{ old('company_address') }}">
            </div>

<div class="rv-vendor-field">
    <label>Contact Person Mobile Number</label>
    <input type="tel" name="contact_mobile" placeholder="Enter Here"
           value="{{ old('contact_mobile') }}"
           maxlength="10" pattern="[0-9]{10}"
           title="Enter a valid 10-digit phone number"
           oninput="this.value = this.value.replace(/[^0-9]/g, '')"
           required>
</div>

<div class="rv-vendor-field">
    <label>Contact Person Email address</label>
    <input type="email" name="contact_email" placeholder="Enter Here"
           value="{{ old('contact_email') }}"
           required>
</div>
<!-- 
            <div class="rv-vendor-field">
                <label>Category</label>
                <select name="category_id">
                    <option value="">Select Categories</option>
                    @foreach($categories as $category)
                        <option value="{{ $category->id }}" {{ old('category_id') == $category->id ? 'selected' : '' }}>
                            {{ $category->category_name }}
                        </option>
                    @endforeach
                </select>
            </div> -->

<div class="rv-vendor-field rv-vendor-field-full">
    <label>Subscription</label>
    <div class="rv-sub-plans">
        @foreach($subscriptions as $index => $sub)
            <label class="rv-sub-plan">
                <input type="radio" name="subscription_id" value="{{ $sub->id }}" {{ $index == 0 ? 'checked' : '' }}>
                <div class="rv-sub-plan-card">
                    <h4>{{ $sub->title }}</h4>
                    <p>{{ $sub->description }}</p>
                    <span class="rv-sub-price">₹{{ number_format($sub->amount) }}</span>
                </div>
            </label>
        @endforeach
    </div>
</div>
        </div>

        <button type="submit" class="rv-vendor-submit">Submit</button>
    </form>
</div>


@if(session('payment_success'))
<script>
document.addEventListener("DOMContentLoaded", function () {
    Swal.fire({
        icon: 'success',
        title: 'Payment Successful!',
        text: 'You are now a registered vendor.',
        confirmButtonText: 'OK',
        confirmButtonColor: '#2563eb'
    }).then(() => {
        window.location.href = "{{ route('slide4') }}";
    });
});
</script>
@endif

@if(session('error'))
<script>
document.addEventListener("DOMContentLoaded", function () {
    Swal.fire({
        icon: 'error',
        title: 'Payment Failed',
        text: "{{ session('error') }}",
        confirmButtonColor: '#2563eb'
    });
});
</script>
@endif

@include('layout.footer')
@endsection