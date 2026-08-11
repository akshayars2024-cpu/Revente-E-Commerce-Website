@extends('layout.master')

@section('title', 'Create Post')

@section('content')
<style>
.rv-upload-box {
    position: relative;
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    gap: 8px;
    height: auto;          /* was: height: 100% */
    min-height: 100px;     /* was: min-height: 160px — lower this to taste */
    border: 1.5px dashed var(--line, #dddddd);
    border-radius: 10px;
    background: #fafafa;
    cursor: pointer;
    transition: border-color 160ms ease, background 160ms ease;
    text-align: center;
    padding: 20px;
    box-sizing: border-box;
}

.rv-upload-box:hover {
    border-color: var(--blue, #2563eb);
    background: #f5f8ff;
}

.rv-upload-box input[type="file"] {
    position: absolute;
    inset: 0;
    opacity: 0;
    cursor: pointer;
}

.rv-upload-icon {
    width: 36px;
    height: 36px;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 50%;
    border: 1.5px solid var(--blue, #2563eb);
    color: var(--blue, #2563eb);
    font-size: 20px;
    line-height: 1;
}

.rv-upload-label {
    font-size: 12px;
    font-weight: 600;
    color: var(--muted, #555555);
}

.rv-upload-preview {
    max-width: 100%;
    max-height: 120px;
    border-radius: 8px;
    object-fit: cover;
    display: none;
}

.rv-upload-preview.has-image {
    display: block;
}

.rv-vendor-field textarea {
    width: 100%;
    min-height: 130px;
    padding: 12px 14px;
    border: 1px solid var(--line, #dddddd);
    border-radius: 8px;
    font-size: 14px;
    color: var(--ink, #111111);
    outline: 0;
    resize: vertical;
    font-family: inherit;
    box-sizing: border-box;
    transition: border-color 160ms ease, box-shadow 160ms ease;
}

.rv-vendor-field textarea:focus {
    border-color: var(--blue, #2563eb);
    box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
}

.rv-vendor-field textarea::placeholder {
    color: #9a9a9a;
}
</style>

<div class="rv-vendor-page">
    <h1 class="rv-vendor-heading">Create Post</h1>


    <form method="POST" action="{{ route('post.store') }}" class="rv-vendor-form" enctype="multipart/form-data">
        @csrf
        <div class="rv-vendor-grid">
            <div class="rv-vendor-field">
                <label>Product Name</label>
                <input type="text" name="product_name" placeholder="Enter Here" value="{{ old('product_name') }}">
            </div>

            <div class="rv-vendor-field">
                <label>Product Image</label>
                <label class="rv-upload-box" for="product_image">
                    <input type="file" name="product_image" id="product_image" accept="image/*" onchange="rvPreviewImage(this)">
                    <span class="rv-upload-icon">+</span>
                    <span class="rv-upload-label">Add Product Image</span>
                    <img class="rv-upload-preview" id="rv-upload-preview-img" src="" alt="">
                </label>
            </div>

            <div class="rv-vendor-field">
                <label>Categories</label>
                <select name="category_id">
                    <option value="">Select Categories</option>
                    @foreach($categories as $category)
                        <option value="{{ $category->id }}" {{ old('category_id') == $category->id ? 'selected' : '' }}>
                            {{ $category->category_name }}
                        </option>
                    @endforeach
                </select>
            </div>

            <div class="rv-vendor-field">
                <label>Product Description</label>
                <textarea name="description" placeholder="Enter Here" rows="4">{{ old('description') }}</textarea>
            </div>

            <div class="rv-vendor-field">
                <label>Price</label>
                <input type="text" name="price" placeholder="Enter Here" value="{{ old('price') }}">
            </div>

            <div class="rv-vendor-field">
                <label>Model</label>
                <input type="text" name="model" placeholder="Enter Here" value="{{ old('model') }}">
            </div>

            <div class="rv-vendor-field">
                <label>Make</label>
                <input type="text" name="make" placeholder="Enter Here" value="{{ old('make') }}">
            </div>

            <div class="rv-vendor-field">
                <label>Location</label>
                <input type="text" name="location" placeholder="Enter Here" value="{{ old('location') }}">
            </div>

            <div class="rv-vendor-field">
                <label>Type</label>
                <input type="text" name="type" placeholder="Enter Here" value="{{ old('type') }}">
            </div>
        </div>

        <button type="submit" class="rv-vendor-submit">Submit</button>
    </form>
</div>

<script>
function rvPreviewImage(input) {
    const preview = document.getElementById('rv-upload-preview-img');
    const box = input.closest('.rv-upload-box');
    if (input.files && input.files[0]) {
        const reader = new FileReader();
        reader.onload = e => {
            preview.src = e.target.result;
            preview.classList.add('has-image');
            box.querySelector('.rv-upload-label').style.display = 'none';
            box.querySelector('.rv-upload-icon').style.display = 'none';
        };
        reader.readAsDataURL(input.files[0]);
    }
}
</script>

@if(session('success'))
<script>
document.addEventListener("DOMContentLoaded", function () {
    Swal.fire({
        icon: 'success',
        title: 'Success!',
        text: "{{ session('success') }}",
        confirmButtonText: 'OK',
        confirmButtonColor: '#2563eb'
    }).then((result) => {
        if (result.isConfirmed) {
            window.location.href = "{{ route('products.all') }}";
        }
    });
});
</script>
@endif

@include('layout.footer')
@endsection