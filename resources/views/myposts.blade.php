@extends('layout.master')

@section('title', 'My Posts')

@section('content')
<div style="padding: 32px 40px 60px;">
    <h1 style="margin-bottom:24px; font-size:26px; font-weight:700; color:var(--ink,#111);">My Posts</h1>

    @if(session('success'))
        <div id="rv-toast" class="rv-toast">
            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                <path d="M20 6L9 17l-5-5"></path>
            </svg>
            {{ session('success') }}
        </div>
    @endif

    @if($products->isEmpty())
        <div class="rv-empty-state">You haven't posted any products yet.</div>
    @else
        <div style="overflow-x:auto; border-radius:12px; box-shadow:0 4px 14px rgba(0,0,0,0.06); background:#fff; border:1px solid #eee;">
            <table style="width:100%; border-collapse:collapse;">
                <thead>
                    <tr style="background:#f8f9fb; text-align:left;">
                        <th style="padding:16px 20px; font-size:12px; font-weight:700; letter-spacing:0.6px; color:var(--muted,#666); text-transform:uppercase; border-right:1px solid #eee; border-bottom:1px solid #eee;">#</th>
                        <th style="padding:16px 20px; font-size:12px; font-weight:700; letter-spacing:0.6px; color:var(--muted,#666); text-transform:uppercase; border-right:1px solid #eee; border-bottom:1px solid #eee;">Product</th>
                        <th style="padding:16px 20px; font-size:12px; font-weight:700; letter-spacing:0.6px; color:var(--muted,#666); text-transform:uppercase; border-right:1px solid #eee; border-bottom:1px solid #eee;">Price</th>
                        <th style="padding:16px 20px; font-size:12px; font-weight:700; letter-spacing:0.6px; color:var(--muted,#666); text-transform:uppercase; border-right:1px solid #eee; border-bottom:1px solid #eee;">Category</th>
                        <th style="padding:16px 20px; font-size:12px; font-weight:700; letter-spacing:0.6px; color:var(--muted,#666); text-transform:uppercase; border-bottom:1px solid #eee;">Posted On</th>
                    </tr>
                </thead>
                <tbody>
                    @foreach($products as $index => $product)
                        <tr style="border-top:1px solid #eee;">
                            <td style="padding:16px 20px; font-size:14px; color:#333; border-right:1px solid #eee;">{{ $index + 1 }}</td>
                            <td style="padding:16px 20px; border-right:1px solid #eee;">
                                <div style="display:flex; align-items:center; gap:12px;">
                                    <img src="{{ $product->product_image ? (Str::contains($product->product_image, '/') ? asset('storage/' . $product->product_image) : asset('/img/uploads/product_lists/' . $product->product_image)) : asset('/img/uploads/product_lists/default.png') }}"
     style="width:48px; height:48px; object-fit:cover; border-radius:8px; flex-shrink:0;">
                                    <a href="{{ route('editpost', $product->id) }}" style="color:var(--ink,#111); font-weight:600; text-decoration:none; font-size:14px;">
                                        {{ $product->product_name }}
                                    </a>
                                </div>
                            </td>
                            <td style="padding:16px 20px; font-size:14px; color:#333; border-right:1px solid #eee;">₹{{ number_format($product->price) }}</td>
                            <td style="padding:16px 20px; font-size:14px; color:#333; border-right:1px solid #eee;">{{ $product->category_id }}</td>
                            <td style="padding:16px 20px; font-size:14px; color:#333; white-space:nowrap;">
                                {{ \Carbon\Carbon::parse($product->created_at)->format('d M Y, h:i A') }}
                            </td>
                        </tr>
                    @endforeach
                </tbody>
            </table>
        </div>
    @endif
</div>
@include('layout.footer')
@endsection