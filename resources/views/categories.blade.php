@extends('layout.master')

@section('title', 'Categories')

@section('content')
<div class="rv-categories-page">
    <div class="rv-section-head">
        <h2>All Categories</h2>
    </div>

    @if($categories->isNotEmpty())
        <div class="rv-categories-page-grid">
            @foreach($categories as $category)
                <a href="{{ url('/products?category_id=' . $category->id) }}" class="rv-category-item">
                    <div class="rv-cat-circle">
                        <img src="{{ asset('img/uploads/categories/' . $category->category_image) }}"
                             alt="{{ $category->category_name }}">
                    </div>
                    <p class="rv-cat-label">{{ $category->category_name }}</p>
                </a>
            @endforeach
        </div>
    @else
        <p style="color:#9aa0a6;">No categories available.</p>
    @endif
</div>

@include('layout.footer')
@endsection