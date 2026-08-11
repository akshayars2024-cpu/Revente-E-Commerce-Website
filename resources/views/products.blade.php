@extends('layout.master')

@section('title', 'Products')

@section('content')
<div class="rv-products-page">
    <aside class="rv-filters-sidebar">
        <h3>Categories</h3>
        <form id="rv-filter-form" method="GET" action="{{ url('/products') }}">
            <div class="rv-filter-group">
                <label class="rv-radio">
                    <input type="radio" name="category_id" value=""
                        {{ !request('category_id') ? 'checked' : '' }}
                        onchange="document.getElementById('rv-filter-form').submit()">
                    All
                </label>

                @foreach($categories as $category)
                    <label class="rv-radio">
                        <input type="radio" name="category_id" value="{{ $category->id }}"
                            {{ request('category_id') == $category->id ? 'checked' : '' }}
                            onchange="document.getElementById('rv-filter-form').submit()">
                        {{ $category->category_name }}
                    </label>
                @endforeach
            </div>

            <h3>Price</h3>
            <div class="rv-price-range">
                <div class="rv-price-field">
                    <label>Min Price</label>
                    <div class="rv-price-input">
                        <span>₹</span>
                        <input type="number" name="min_price" value="{{ request('min_price') }}">
                    </div>
                </div>
                <div class="rv-price-field">
                    <label>Max Price</label>
                    <div class="rv-price-input">
                        <span>₹</span>
                        <input type="number" name="max_price" value="{{ request('max_price') }}">
                    </div>
                </div>
            </div>
            <button type="submit" class="rv-apply-btn">Apply</button>
        </form>
    </aside>

    <main class="rv-products-main">
        <h1>Products</h1>

        @if($products->isNotEmpty())
            <div class="rv-products-page-grid">
                @foreach($products as $product)
                    <a href="{{ url('/productspage?product_id=' . $product->id) }}" class="rv-product-card">
                        <div class="rv-product-img-frame">
                            <img src="{{ asset('/img/uploads/product_lists/' . ($product->product_image ?? 'default.png')) }}"
                                 alt="{{ $product->product_name }}" class="rv-product-img">
                        </div>
                        
                        <h3 class="rv-product-title">{{ $product->product_name }}</h3>
                        @if(!empty($product->description))
                            <p class="rv-product-desc">
                                {{ \Illuminate\Support\Str::limit($product->description, 80) }}
                            </p>
                        @endif
                        @if(!empty($product->location))
                            <div class="rv-product-loc">
                                <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M12 21s-7-6.4-7-11a7 7 0 0 1 14 0c0 4.6-7 11-7 11z"></path><circle cx="12" cy="10" r="2.5"></circle></svg>
                                <span>{{ $product->location }}</span>
                            </div>
                        @endif
                        <p class="rv-product-price">₹{{ number_format($product->price) }}</p>
                    </a>
                @endforeach
            </div>
            <div class="rv-pagination">
                {{ $products->appends(request()->query())->links('vendor.pagination.custom') }}
            </div>
        @else
            <p style="color:#9aa0a6;">No products available.</p>
        @endif
    </main>
</div>
@include('layout.footer')
@endsection