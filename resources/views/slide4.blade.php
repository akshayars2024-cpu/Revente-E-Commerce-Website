@extends('layout.master')

@section('title', 'Slide 4')

@section('content')

{{-- Banner video --}}
@if($videoBanner)
{{-- Banner video --}}
<div class="rv-banner-video-wrap">
<video
    id="rv-banner-video"
    class="rv-banner-video"
    autoplay
    muted
    loop
    playsinline
    preload="auto">
        <source src="{{ asset('img/uploads/banners/'.$videoBanner->banner_video) }}" type="video/mp4">
        Your browser does not support the video tag.
    </video>
</div>
@endif


{{-- Categories --}}
<div class="rv-section-head">
    <h2>Categories</h2>
    <a href="{{ url('/categories') }}" class="rv-see-all">
        See all
        <svg width="8" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3" stroke-linecap="round" stroke-linejoin="round"><polyline points="9 18 15 12 9 6"></polyline></svg>
    </a>
</div>

<div class="rv-category-carousel">
    <div class="rv-category-track">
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
</div>

{{-- Products --}}
<div class="rv-section-head">
    <h2>Products</h2>
    <a href="{{ url('/products') }}" class="rv-see-all">
        See all
        <svg width="8" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3" stroke-linecap="round" stroke-linejoin="round"><polyline points="9 18 15 12 9 6"></polyline></svg>
    </a>
</div>

@if(isset($products) && $products->isNotEmpty())
    <div class="rv-product-carousel">

        <div class="rv-product-grid" id="rv-product-grid">
            @foreach($products as $product)
                <a href="{{ url('/productspage?product_id=' . $product->id) }}" class="rv-product-card">
                    <div class="rv-product-img-frame">
                        <img src="{{ asset('/img/uploads/product_lists/' . ($product->product_image ?? 'default.png')) }}"
                             alt="{{ $product->product_name ?? '' }}"
                             class="rv-product-img">
                    </div>

                    <h3 class="rv-product-title">{{ $product->product_name }}</h3>

                    @if(!empty($product->description))
                        <p class="rv-product-desc">
                            {{ \Illuminate\Support\Str::limit($product->description, 80) }}
                        </p>
                    @endif

                    @if(!empty($product->location))
                        <div class="rv-product-loc">
                            <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                <path d="M12 21s-7-6.4-7-11a7 7 0 0 1 14 0c0 4.6-7 11-7 11z"></path>
                                <circle cx="12" cy="10" r="2.5"></circle>
                            </svg>
                            <span>{{ $product->location }}</span>
                        </div>
                    @endif

                    <p class="rv-product-price">₹{{ number_format($product->price) }}</p>
                </a>
            @endforeach
        </div>
    </div>
@else
    <p style="color:#9aa0a6;">No products available.</p>
@endif
@include('layout.footer')

@endsection

@section('scripts')
<script>
  document.addEventListener('DOMContentLoaded', function () {

    function wireGroup(containerEl, itemSelector, dimPage) {
      if (!containerEl) return;
      var items = containerEl.querySelectorAll(itemSelector);

      function activate(item) {
        containerEl.classList.add('rv-has-active');
        if (dimPage) document.body.classList.add('rv-dim-bg');
        items.forEach(function (el) {
          el.classList.toggle('is-active', el === item);
        });
      }
      function clearActive() {
        containerEl.classList.remove('rv-has-active');
        if (dimPage) document.body.classList.remove('rv-dim-bg');
        items.forEach(function (el) { el.classList.remove('is-active'); });
      }

      items.forEach(function (item) {
        item.addEventListener('mouseenter', function () { activate(item); });
        item.addEventListener('touchstart', function () { activate(item); }, { passive: true });
      });
      containerEl.addEventListener('mouseleave', clearActive);
      document.addEventListener('touchstart', function (e) {
        if (!containerEl.contains(e.target)) clearActive();
      }, { passive: true });
    }

    wireGroup(document.getElementById('rv-product-grid'), '.rv-product-card', true);
    wireGroup(document.querySelector('.rv-category-track'), '.rv-category-item', false);

    // ---- Category carousel arrows ----
    const catTrack = document.getElementById('rv-category-track');
    const catPrevBtn = document.getElementById('rv-cat-prev');
    const catNextBtn = document.getElementById('rv-cat-next');

    if (catTrack && catPrevBtn && catNextBtn) {
      const catScrollAmount = 400;

      catPrevBtn.addEventListener('click', function () {
        catTrack.scrollBy({ left: -catScrollAmount, behavior: 'smooth' });
      });

      catNextBtn.addEventListener('click', function () {
        catTrack.scrollBy({ left: catScrollAmount, behavior: 'smooth' });
      });

      function updateCatArrows() {
        catPrevBtn.classList.toggle('is-hidden', catTrack.scrollLeft <= 0);
        catNextBtn.classList.toggle('is-hidden', catTrack.scrollLeft + catTrack.clientWidth >= catTrack.scrollWidth - 5);
      }

      catTrack.addEventListener('scroll', updateCatArrows);
      updateCatArrows();
    }

    
  });
</script>
@endsection