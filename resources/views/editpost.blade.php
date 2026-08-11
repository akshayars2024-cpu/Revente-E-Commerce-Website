@extends('layout.master')

@section('title', 'Edit Post')

@section('content')
<style>
.rv-upload-box {
    position: relative;
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    gap: 8px;
    height: auto;
    min-height: 100px;
    border: 1.5px dashed var(--line, #dddddd);
    border-radius: 10px;
    background: #fafafa;
    cursor: pointer;
    text-align: center;
    padding: 20px;
    box-sizing: border-box;
}
.rv-upload-box input[type="file"] {
    position: absolute;
    inset: 0;
    opacity: 0;
    cursor: pointer;
}
.rv-vendor-field textarea {
    width: 100%;
    min-height: 130px;
    padding: 12px 14px;
    border: 1px solid var(--line, #dddddd);
    border-radius: 8px;
    font-size: 14px;
    outline: 0;
    resize: vertical;
    font-family: inherit;
    box-sizing: border-box;
}
</style>

<div class="rv-vendor-page">
    <h1 class="rv-vendor-heading">Edit Post</h1>

    <form method="POST" action="{{ route('post.update', $product->id) }}" class="rv-vendor-form" enctype="multipart/form-data">
        @csrf
        <div class="rv-vendor-grid">
            <div class="rv-vendor-field">
                <label>Product Name</label>
                <input type="text" name="product_name" value="{{ old('product_name', $product->product_name) }}">
            </div>

            <div class="rv-vendor-field">
                <label>Product Image</label>
                <label class="rv-upload-box" for="product_image">
                    <input type="file" name="product_image" id="product_image" accept="image/*">
                    <span>Click to change image</span>
                @if($images->isNotEmpty())
                    <img src="{{ Str::contains($images->first(), '/') ? asset('storage/' . $images->first()) : asset('/img/uploads/product_lists/' . $images->first()) }}"
                        style="max-height:80px; margin-top:8px; border-radius:6px;">
                @endif
                </label>
            </div>

            <div class="rv-vendor-field">
                <label>Categories</label>
                <select name="category_id">
                    @foreach($categories as $category)
                        <option value="{{ $category->id }}" {{ old('category_id', $product->category_id) == $category->id ? 'selected' : '' }}>
                            {{ $category->category_name }}
                        </option>
                    @endforeach
                </select>
            </div>

            <div class="rv-vendor-field">
                <label>Product Description</label>
                <textarea name="description">{{ old('description', $product->description) }}</textarea>
            </div>

            <div class="rv-vendor-field">
                <label>Price</label>
                <input type="text" name="price" value="{{ old('price', $product->price) }}">
            </div>

            <div class="rv-vendor-field">
                <label>Model</label>
                <input type="text" name="model" value="{{ old('model', $product->model) }}">
            </div>

            <div class="rv-vendor-field">
                <label>Make</label>
                <input type="text" name="make" value="{{ old('make', $product->make) }}">
            </div>

            <div class="rv-vendor-field">
                <label>Location</label>
                <input type="text" name="location" value="{{ old('location', $product->location) }}">
            </div>

            <div class="rv-vendor-field">
                <label>Type</label>
                <input type="text" name="type" value="{{ old('type', $product->type) }}">
            </div>
        </div>

        <button type="submit" class="rv-vendor-submit">Update Post</button>
    </form>
</div>
@include('layout.footer')
@endsection