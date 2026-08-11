<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use DB;
use Illuminate\Support\Facades\Auth;
use Stripe\Stripe;
use Stripe\Checkout\Session as StripeSession;


class SiteController extends Controller
{

public function slide4()
{
    $products = DB::table('product_lists')
        ->leftJoin('product_images', 'product_lists.id', '=', 'product_images.product_id')
        ->select('product_lists.*', DB::raw('MIN(product_images.product_images) as product_image'))
        ->where('product_lists.is_display', 'YES')
        ->when(auth()->check(), function ($query) {
            $query->where('product_lists.user_id', '!=', auth()->id());
        })
        ->groupBy('product_lists.id')
        ->get();

    $categories = DB::table('categories')->get();

    $videoBanner = DB::table('banners')
        ->whereNotNull('banner_video')
        ->where('is_display', 'YES')
        ->orderBy('position')
        ->first();

    return view('slide4', compact('products', 'categories', 'videoBanner'));
}
public function allProducts(Request $request)
{
    $query = DB::table('product_lists')
        ->leftJoin('product_images', 'product_lists.id', '=', 'product_images.product_id')
        ->select('product_lists.*', DB::raw('MIN(product_images.product_images) as product_image'))
        ->where('product_lists.is_display', 'YES');

    // Exclude the logged-in user's own posted products
    if (Auth::check()) {
        $query->where('product_lists.user_id', '!=', Auth::id());
    }

    if ($request->filled('search')) {
        $query->where('product_lists.product_name', 'like', '%' . $request->search . '%');
    }

    if ($request->filled('category_id')) {
        $query->where('product_lists.category_id', $request->category_id);
    }

    if ($request->filled('min_price')) {
        $query->where('product_lists.price', '>=', $request->min_price);
    }

    if ($request->filled('max_price')) {
        $query->where('product_lists.price', '<=', $request->max_price);
    }

    $products = $query->groupBy('product_lists.id')->paginate(12);
    $categories = DB::table('categories')->get();

    return view('products', compact('products', 'categories'));
}

    public function allCategories()
    {
        $categories = DB::table('categories')->get();

        return view('categories', compact('categories'));
    }
public function productPage(Request $request)
{
    $product = DB::table('product_lists')
        ->leftJoin('product_images', 'product_lists.id', '=', 'product_images.product_id')
        ->leftJoin('users', 'product_lists.user_id', '=', 'users.id')
        ->leftJoin('vendor_details', 'product_lists.user_id', '=', 'vendor_details.user_id')
        ->select(
            'product_lists.*',
            DB::raw('MIN(users.name) as seller_name'),
            DB::raw('MIN(users.mobile) as seller_phone'),
            DB::raw('MIN(users.email) as seller_user_email'),
            DB::raw('MIN(vendor_details.whatsapp_no) as seller_whatsapp'),
            DB::raw('MIN(vendor_details.contact_email) as seller_vendor_email'),
            DB::raw('MIN(product_images.product_images) as product_image')
        )
        ->where('product_lists.id', $request->product_id)
        ->where('product_lists.is_display', 'YES')
        ->groupBy('product_lists.id')
        ->first();

    if (!$product) {
        abort(404);
    }

    $images = DB::table('product_images')
        ->where('product_id', $request->product_id)
        ->pluck('product_images');

    $relatedProducts = DB::table('product_lists')
        ->leftJoin('product_images', 'product_lists.id', '=', 'product_images.product_id')
        ->select('product_lists.*', DB::raw('MIN(product_images.product_images) as product_image'))
        ->where('product_lists.category_id', $product->category_id)
        ->where('product_lists.id', '!=', $product->id)
        ->where('product_lists.is_display', 'YES')
        ->groupBy('product_lists.id')
        ->limit(4)
        ->get();

    $categories = DB::table('categories')->get();
    $currentUser = auth()->user();

    return view('productspage', compact('product', 'images', 'relatedProducts', 'categories', 'currentUser'));
}
    public function searchSuggestions(Request $request)
    {
        $term = $request->query('q');

        if (!$term) {
            return response()->json([]);
        }

        $results = DB::table('product_lists')
            ->select('id', 'product_name')
            ->where('is_display', 'YES')
            ->when(auth()->check(), function ($query) {
                $query->where('user_id', '!=', auth()->id());
            })
            ->where('product_name', 'LIKE', '%' . $term . '%')
            ->limit(6)
            ->get();

        return response()->json($results);
    }

    public function becomeVendor()
    {
        if (!Auth::check()) {
            return redirect()->route('login');
        }

        $categories = DB::table('categories')->get();

        $subscriptions = DB::table('subscription_lists')
            ->where('is_display', 'YES')
            ->orderBy('position')
            ->get();

        return view('vendor', compact('categories', 'subscriptions'));
    }

    public function storeVendor(Request $request)
    {
        $request->validate([
            'seller_name'      => 'required|string|max:255',
            'company_name'     => 'required|string|max:255',
            'company_address'  => 'required|string|max:255',
            'contact_email'    => 'required|email',
            'contact_mobile'   => 'required|digits:10',
            'subscription_id'  => 'required',
        ]);

        $subscription = DB::table('subscription_lists')->where('id', $request->subscription_id)->first();

        if (!$subscription) {
            return back()->withErrors(['subscription_id' => 'Invalid subscription selected.']);
        }

        session(['pending_vendor_data' => [
            'user_id'          => auth()->id() ?? 0,
            'category_id'      => $request->category_id ?? 0,
            'seller_name'      => $request->seller_name,
            'company_name'     => $request->company_name,
            'company_address'  => $request->company_address,
            'contact_mobile'   => $request->contact_mobile,
            'contact_email'    => $request->contact_email,
            'gst_no'           => $request->gst_no,
            'whatsapp_no'      => $request->whatsapp_no,
            'subscription_id'  => $request->subscription_id,
            'duration_days'    => $subscription->duration ?? 365,
        ]]);

        Stripe::setApiKey(config('services.stripe.secret'));

        $checkoutSession = StripeSession::create([
            'payment_method_types' => ['card'],
            'line_items' => [[
                'price_data' => [
                    'currency'     => 'inr',
                    'product_data' => ['name' => $subscription->title],
                    'unit_amount'  => $subscription->amount * 100,
                ],
                'quantity' => 1,
            ]],
            'mode' => 'payment',
            'success_url' => route('vendor.payment.success') . '?session_id={CHECKOUT_SESSION_ID}',
            'cancel_url'  => route('vendor.payment.cancel'),
        ]);

        return redirect($checkoutSession->url);
    }

    public function vendorPaymentSuccess(Request $request)
    {
        Stripe::setApiKey(config('services.stripe.secret'));

        $checkoutSession = StripeSession::retrieve($request->query('session_id'));

        if ($checkoutSession->payment_status !== 'paid') {
            return redirect('/become-vendor')->with('error', 'Payment was not completed.');
        }

        $data = session('pending_vendor_data');

        if (!$data) {
            return redirect('/become-vendor')->with('error', 'Session expired. Please try again.');
        }

   $from = now();
$to = now()->addDays((int) $data['duration_days']);

        DB::table('vendor_details')->insert([
            'user_id'                     => $data['user_id'],
            'category_id'                 => $data['category_id'],
            'seller_name'                 => $data['seller_name'],
            'company_name'                => $data['company_name'],
            'company_address'             => $data['company_address'],
            'contact_mobile'              => $data['contact_mobile'],
            'contact_email'               => $data['contact_email'],
            'gst_no'                      => $data['gst_no'],
            'whatsapp_no'                 => $data['whatsapp_no'],
            'is_notify'                   => 1,
            'verified_flag'                => 0,
            'subscription_id'             => $data['subscription_id'],
            'subscription_from'           => $from,
            'subscription_to'             => $to,
            'current_subscription_status' => 'ACTIVE',
            'created_at'                  => now(),
            'updated_at'                  => now(),
        ]);

        DB::table('users')->where('id', $data['user_id'])->update([
            'user_type'  => 'VENDOR',
            'is_vendor'  => 1,
            'updated_at' => now(),
        ]);

        session()->forget('pending_vendor_data');

        return redirect()->route('products.all')->with('payment_success', true);
    }

    public function vendorPaymentCancel()
    {
        return redirect('/become-vendor')->with('error', 'Payment was cancelled.');
    }

        public function postPage()
    {
        if (!Auth::check()) {
            return redirect()->route('login');
        }

        $categories = DB::table('categories')->get();

        return view('post', compact('categories'));
    }

public function storePost(Request $request)
{
    $request->validate([
        'product_name'  => 'required|string|max:255',
        'category_id'   => 'required',
        'price'         => 'required|numeric',
        'make'          => 'nullable|string|max:255',
        'model'         => 'nullable|string|max:255',
        'type'          => 'nullable|string|max:255',
        'location'      => 'nullable|string|max:255',
        'description'   => 'nullable|string',
        'product_image' => 'nullable|image|max:4096',
    ]);

    $productId = DB::table('product_lists')->insertGetId([
        'user_id'      => auth()->id() ?? 0,
        'category_id'  => $request->category_id,
        'product_name' => $request->product_name,
        'price'        => $request->price,
        'make'         => $request->make,
        'model'        => $request->model,
        'type'         => $request->type,
        'location'     => $request->location,
        'description'  => $request->description,
        'is_display'   => 'YES',
        'created_at'   => now(),
        'updated_at'   => now(),
    ]);

    if ($request->hasFile('product_image')) {
        $file = $request->file('product_image');
        $filename = time() . '_' . $file->getClientOriginalName();
        $file->move(public_path('img/uploads/product_lists'), $filename);

        DB::table('product_images')->insert([
            'product_id'     => $productId,
            'product_images' => $filename,
            'created_at'     => now(),
            'updated_at'     => now(),
        ]);
    }

    return redirect('/create-post')->with('success', 'Your product has been posted!');
}
public function storeEnquiry(Request $request)
{
    if (!Auth::check()) {
        return response()->json(['status' => 'error', 'message' => 'Please login to send an enquiry.'], 401);
    }

    $request->validate([
        'product_id' => 'required',
        'message'    => 'nullable|string|max:255',
    ]);

    $product = DB::table('product_lists')->where('id', $request->product_id)->first();

    DB::table('product_enquiry')->insert([
        'user_id'    => auth()->id(),
        'product_id' => $request->product_id,
        'vendor_id'  => $product->vendor_id ?? null,
        'message'    => $request->message,
        'status'     => 'ENQUIRED',
        'created_at' => now(),
    ]);

    return response()->json(['status' => 'success']);
}

public function enquiryList()
{
    $vendor = DB::table('vendor_details')->where('user_id', Auth::id())->first();

    $enquiries = DB::table('product_enquiry')
        ->join('product_lists', 'product_enquiry.product_id', '=', 'product_lists.id')
        ->join('users', 'product_enquiry.user_id', '=', 'users.id')
        ->leftJoin('product_images', 'product_lists.id', '=', 'product_images.product_id')
        ->where('product_enquiry.vendor_id', $vendor->id ?? 0)
        ->select(
            'product_enquiry.id',
            'product_lists.product_name',
            'product_images.product_images as product_image',
            'users.name as sender_name',
            'product_enquiry.message',
            'product_enquiry.status',
            'product_enquiry.created_at'
        )
        ->orderBy('product_enquiry.created_at', 'desc')
        ->get();

    return view('enquiry', ['enquiries' => $enquiries]);
}

public static function getNotifications()
{
    if (!Auth::check()) return collect();

    $user = Auth::user();
    $notifications = collect();

    if ($user->user_type === 'VENDOR') {
        $vendor = DB::table('vendor_details')->where('user_id', $user->id)->first();
        if ($vendor) {
            $newEnquiries = DB::table('product_enquiry')
                ->where('vendor_id', $vendor->id)
                ->where('status', 'ENQUIRED')
                ->count();

            if ($newEnquiries > 0) {
                $notifications->push([
                    'message' => "You have {$newEnquiries} new enquir" . ($newEnquiries > 1 ? 'ies' : 'y') . ".",
                    'link' => route('enquiry.list'),
                ]);
            }
        }
    }

    if (empty($user->user_profile_image)) {
        $notifications->push([
            'message' => 'Add a profile photo to complete your profile.',
            'link' => route('editpro'),
        ]);
    }

    if ($user->user_type === 'USER') {
        $notifications->push([
            'message' => 'Start selling! Become a vendor today.',
            'link' => url('/become-vendor'),
        ]);
    }

    return $notifications;
}

public function myPosts()
{
    if (!Auth::check() || auth()->user()->user_type !== 'VENDOR') {
        abort(403);
    }

    $products = DB::table('product_lists')
        ->leftJoin('product_images', 'product_lists.id', '=', 'product_images.product_id')
        ->select('product_lists.*', DB::raw('MIN(product_images.product_images) as product_image'))
        ->where('product_lists.user_id', auth()->id())
        ->groupBy('product_lists.id')
        ->orderBy('product_lists.created_at', 'desc')
        ->get();

    return view('myposts', compact('products'));
}

public function editPost($id)
{
    $product = DB::table('product_lists')
        ->where('id', $id)
        ->where('user_id', auth()->id())
        ->first();

    if (!$product) {
        abort(404);
    }

    $categories = DB::table('categories')->get();

    $images = DB::table('product_images')
        ->where('product_id', $id)
        ->pluck('product_images');

    return view('editpost', compact('product', 'categories', 'images'));
}

public function updatePost(Request $request, $id)
{
    $product = DB::table('product_lists')
        ->where('id', $id)
        ->where('user_id', auth()->id())
        ->first();

    if (!$product) {
        abort(404);
    }

    $request->validate([
        'product_name'  => 'required|string|max:255',
        'category_id'   => 'required',
        'price'         => 'required|numeric',
        'make'          => 'nullable|string|max:255',
        'model'         => 'nullable|string|max:255',
        'type'          => 'nullable|string|max:255',
        'location'      => 'nullable|string|max:255',
        'description'   => 'nullable|string',
        'product_image' => 'nullable|image|max:4096',
    ]);

    DB::table('product_lists')->where('id', $id)->update([
        'product_name' => $request->product_name,
        'category_id'  => $request->category_id,
        'price'        => $request->price,
        'make'         => $request->make,
        'model'        => $request->model,
        'type'         => $request->type,
        'location'     => $request->location,
        'description'  => $request->description,
        'updated_at'   => now(),
    ]);

    if ($request->hasFile('product_image')) {
        $file = $request->file('product_image');
        $filename = time() . '_' . $file->getClientOriginalName();
        $file->move(public_path('img/uploads/product_lists'), $filename);

        DB::table('product_images')->insert([
            'product_id'     => $id,
            'product_images' => $filename,
            'created_at'     => now(),
            'updated_at'     => now(),
        ]);
    }

    return redirect()->route('myposts')->with('success', 'Product updated successfully!');
}

public function disclaimer()
{
    $settings = DB::table('admin_settings')->first();

    return view('disclaimer', compact('settings'));
}

public function privacyPolicy()
{
    $settings = DB::table('admin_settings')->first();

    return view('privacy-policy', compact('settings'));
}

public function termsConditions()
{
    $settings = DB::table('admin_settings')->first();

    return view('terms-conditions', compact('settings'));
}

public function faq()
{
    $settings = DB::table('admin_settings')->first();
    $faqs = DB::table('faqs')->get();

    return view('faq', compact('settings', 'faqs'));
}

public function contactUs()
{
    $settings = DB::table('admin_settings')->first();

    return view('contact-us', compact('settings'));
}


}