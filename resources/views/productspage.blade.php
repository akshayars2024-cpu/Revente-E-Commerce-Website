@extends('layout.master')

@section('title', $product->product_name)

@section('content')
<div class="rv-pd-page">

    <div class="rv-pd-top">
        <div class="rv-pd-img-frame">
            <img src="{{ asset('storage/' . ($product->product_image ?? '')) }}" alt="{{ $product->product_name }}">
        </div>

        <div class="rv-pd-info">
            <h1>{{ $product->product_name }}</h1>
            <p class="rv-pd-price">₹{{ number_format($product->price) }}</p>

            <div class="rv-pd-meta">
                <div>
                    <span class="rv-pd-meta-label">Make</span>
                    <span class="rv-pd-meta-value">{{ $product->make ?? '-' }}</span>
                </div>
                <div>
                    <span class="rv-pd-meta-label">Model</span>
                    <span class="rv-pd-meta-value">{{ $product->model ?? '-' }}</span>
                </div>
                <div>
                    <span class="rv-pd-meta-label">Type</span>
                    <span class="rv-pd-meta-value">{{ $product->type ?? '-' }}</span>
                </div>
                <div>
                    <span class="rv-pd-meta-label">Location</span>
                    <span class="rv-pd-meta-value">{{ $product->location ?? '-' }}</span>
                </div>
            </div>

            <div class="rv-pd-gallery">
                @foreach($images as $img)
                    <img src="{{ asset('storage/' . $img) }}" alt="{{ $product->product_name }}">
                @endforeach
            </div>

<div class="rv-pd-seller">
    <span class="rv-pd-seller-label">Seller</span>
    <p class="rv-pd-seller-name">{{ $product->seller_name ?? 'Seller' }}</p>

  <div class="d-flex align-items-center flex-wrap" style="gap: 20px; padding-top: 20px;">
<a href="tel:{{ $product->seller_phone ?? '' }}" class="rv-pd-contact-btn" style="margin-bottom: 20px;">
    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72c.127.96.361 1.903.7 2.81a2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.27a2 2 0 0 1 2.11-.45c.907.339 1.85.573 2.81.7A2 2 0 0 1 22 16.92z"></path></svg>
    Contact seller
</a>

        @if($product->seller_whatsapp)
            <a href="https://wa.me/91{{ preg_replace('/\D/', '', $product->seller_whatsapp) }}"
               target="_blank"
               rel="noopener"
               class="rv-pd-contact-btn"
               title="Chat on WhatsApp"
               style="background:#25D366; border-color:#25D366;">
                <svg width="16" height="16" viewBox="0 0 24 24" fill="currentColor"><path d="M12.04 2C6.58 2 2.13 6.45 2.13 11.91c0 1.75.46 3.45 1.32 4.95L2 22l5.25-1.38a9.87 9.87 0 0 0 4.79 1.22h.01c5.46 0 9.91-4.45 9.91-9.91 0-2.65-1.03-5.14-2.9-7.01A9.82 9.82 0 0 0 12.04 2zm0 18.02h-.01a8.2 8.2 0 0 1-4.18-1.15l-.3-.18-3.11.82.83-3.03-.2-.31a8.19 8.19 0 0 1-1.25-4.36c0-4.54 3.7-8.24 8.25-8.24 2.2 0 4.27.86 5.83 2.42a8.17 8.17 0 0 1 2.41 5.83c0 4.55-3.7 8.2-8.27 8.2zm4.52-6.16c-.25-.12-1.47-.72-1.7-.81-.23-.08-.39-.12-.56.13-.17.25-.64.81-.79.97-.14.17-.29.19-.54.06-.25-.12-1.04-.38-1.99-1.22-.73-.66-1.23-1.46-1.37-1.71-.14-.25-.02-.38.11-.51.11-.11.25-.29.37-.43.12-.14.16-.25.25-.41.08-.17.04-.31-.02-.43-.06-.12-.56-1.36-.77-1.86-.2-.48-.41-.42-.56-.43-.15-.01-.31-.01-.48-.01-.17 0-.43.06-.66.31-.23.25-.86.85-.86 2.07 0 1.22.89 2.4 1.01 2.56.12.17 1.75 2.67 4.24 3.74.59.26 1.06.41 1.42.52.6.19 1.14.16 1.57.1.48-.07 1.47-.6 1.68-1.18.21-.58.21-1.08.14-1.18-.06-.1-.23-.16-.48-.28z"/></svg>
                WhatsApp
            </a>
        @endif

        @if($product->seller_vendor_email ?? $product->seller_user_email)
            <a href="mailto:{{ $product->seller_vendor_email ?? $product->seller_user_email }}"
               class="rv-pd-contact-btn"
               title="Send an email"
               style="background:#2563eb; border-color:#2563eb;">
                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"></path><polyline points="22,6 12,13 2,6"></polyline></svg>
                Email
            </a>
        @endif
    </div>
</div>
        </div>
    </div>

    <div class="rv-pd-desc">
        <h3>Product Description</h3>
        <p>{{ $product->description }}</p>
    </div>

    @if($relatedProducts->isNotEmpty())
        <div class="rv-section-head">
            <h2>Related Products</h2>
        </div>
        <div class="rv-pd-related-grid">
            @foreach($relatedProducts as $rp)
                <a href="{{ url('/productspage?product_id=' . $rp->id) }}" class="rv-product-card">
                    <div class="rv-product-img-frame">
                        <img src="{{ asset('storage/' . ($rp->product_image ?? '')) }}" alt="{{ $rp->product_name }}" class="rv-product-img">
                    </div>
                    <h3 class="rv-product-title">{{ $rp->product_name }}</h3>
                    @if(!empty($rp->description))
                        <p class="rv-product-desc">{{ \Illuminate\Support\Str::limit($rp->description, 80) }}</p>
                    @endif
                    <p class="rv-product-price">₹{{ number_format($rp->price) }}</p>
                </a>
            @endforeach
        </div>
    @endif
</div>

<div id="rv-enquiry-overlay" class="rv-modal-overlay">
    <div class="rv-modal-box">
        <div class="rv-modal-header">
            <div>
                <h2>Product Enquiry</h2>
                <p>Fill in your details and we'll contact you soon.</p>
            </div>
            <button type="button" id="rv-enquiry-close" class="rv-modal-close">&times;</button>
        </div>
        <div class="rv-modal-avatar">
            <img src="{{ asset('img/uploads/userdocs/avatar.png') }}" alt="Seller">
        </div>
        <p class="rv-modal-seller-name">{{ $product->seller_name ?? 'Seller' }}</p>
        <form id="rv-enquiry-form">
            @csrf
            <input type="hidden" name="product_id" value="{{ $product->id }}">
            <div class="rv-vendor-grid">
                <div class="rv-vendor-field">
                    <label>Name</label>
                    <input type="text" value="{{ $currentUser->name ?? '' }}" readonly>
                </div>
                <div class="rv-vendor-field">
                    <label>Mobile</label>
                    <input type="text" value="{{ $currentUser->mobile ?? '' }}" readonly>
                </div>
                <div class="rv-vendor-field">
                    <label>Email</label>
                    <input type="text" value="{{ $currentUser->email ?? '' }}" readonly>
                </div>
                <div class="rv-vendor-field">
                    <label>City</label>
                    <input type="text" value="{{ $currentUser->city ?? '' }}" readonly>
                </div>
                <div class="rv-vendor-field rv-vendor-field-full">
                    <label>Message</label>
                    <textarea name="message" rows="4" placeholder="Write your enquiry..."></textarea>
                </div>
            </div>
            <div class="rv-modal-actions">
                <button type="button" id="rv-enquiry-cancel" class="rv-modal-cancel-btn">Cancel</button>
                <button type="submit" class="rv-modal-send-btn">Send Enquiry</button>
            </div>
        </form>
    </div>
</div>
@endsection

@section('scripts')
<script>
document.addEventListener("DOMContentLoaded", function () {
    const overlay = document.getElementById('rv-enquiry-overlay');
    const openBtn = document.querySelector('.rv-pd-contact-btn');
    const closeBtn = document.getElementById('rv-enquiry-close');
    const cancelBtn = document.getElementById('rv-enquiry-cancel');
    const form = document.getElementById('rv-enquiry-form');
    if (openBtn) {
        openBtn.addEventListener('click', function (e) {
            e.preventDefault();
            overlay.classList.add('is-open');
        });
    }
    [closeBtn, cancelBtn].forEach(btn => {
        btn.addEventListener('click', function () {
            overlay.classList.remove('is-open');
        });
    });
    overlay.addEventListener('click', function (e) {
        if (e.target === overlay) overlay.classList.remove('is-open');
    });
    form.addEventListener('submit', async function (e) {
        e.preventDefault();
        const formData = new FormData(form);
        const csrfToken = document.querySelector('meta[name="csrf-token"]').content;
        try {
            const res = await fetch("{{ route('product.enquiry') }}", {
                method: "POST",
                headers: { "X-CSRF-TOKEN": csrfToken },
                body: formData,
            });
            const data = await res.json();
            if (res.ok && data.status === "success") {
                alert('Enquiry sent successfully!');
                overlay.classList.remove('is-open');
                form.reset();
            } else {
                alert(data.message || 'Could not send enquiry.');
            }
        } catch (err) {
            alert('Something went wrong.');
        }
    });
});
</script>
@endsection