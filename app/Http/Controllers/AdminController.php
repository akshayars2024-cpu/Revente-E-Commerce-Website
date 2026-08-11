<?php

namespace App\Http\Controllers;
use App\Models\User;
use App\Models\ProductList;
use App\Models\ProductEnquiry;// maps to product_enquiry table
use Illuminate\Http\Request;
use App\Models\Banner;
use App\Models\Category;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;

class AdminController extends Controller
{
    
public function index()
{
    $users = User::where('user_type', 'USER')
        ->where('user_delete_flag', 0)
        ->latest()
        ->take(8)
        ->get();

    $vendors = User::where('user_type', 'VENDOR')
        ->where('user_delete_flag', 0)
        ->latest()
        ->take(8)
        ->get();

    $metrics = [
        'productsCount'  => ProductList::where('delete_flag', 1)->count(),
        'vendorsCount'   => User::where('user_type', 'VENDOR')->where('user_delete_flag', 0)->count(),
        'usersCount'     => User::where('user_delete_flag', 0)->count(),
        'enquiriesCount' => ProductEnquiry::count(),
    ];

    return view('admin.html.index', compact('users', 'vendors', 'metrics'));
}

public function createUser()
{
    return view('admin.html.add-user');
}

public function usersIndex()
{
    $users = User::where('user_type', 'USER')
        ->where('user_delete_flag', 0)
        ->latest()
        ->paginate(15);

    return view('admin.html.users', compact('users'));
}

public function vendorsIndex()
{
    $vendors = User::where('user_type', 'VENDOR')
        ->where('user_delete_flag', 0)
        ->latest()
        ->paginate(15);

    return view('admin.html.vendors', compact('vendors'));
}

/**
 * GET /admin/users/{user}
 * Shows a single user's details.
 */
public function show(User $user)
{
    return view('admin.html.user-details', compact('user'));
}

public function store(Request $request)
{
    $validated = $request->validate([
        'first_name' => ['required', 'string', 'max:40'],
        'location'   => ['required', 'string', 'max:40'],
        'email'      => ['required', 'email', 'max:100', 'unique:users,email'],
        'phone'      => ['required', 'string', 'max:20'],
    ]);

    User::create([
        'name'      => $validated['first_name'],
        'city'      => $validated['location'],
        'email'     => $validated['email'],
        'mobile'    => $validated['phone'],
        'user_type' => 'USER',
    ]);

    return redirect()
        ->route('admin.users.index')
        ->with('status', 'User created successfully.');
}
public function productsIndex()
{
    $products = ProductList::where('delete_flag', 1)
        ->latest()
        ->with('images')
        ->paginate(15);

    $categories = Category::where('cat_delete_flag', 0)
        ->orderBy('category_position')
        ->get();

    return view('admin.html.products', compact('products', 'categories'));
}

public function editProduct($id)
{
    $product = ProductList::with('images')->findOrFail($id);

    $categories = Category::where('cat_delete_flag', 0)
        ->orderBy('category_position')
        ->get();

    return view('admin.html.products-edit', compact('product', 'categories'));
}
public function updateProduct(Request $request, $id)
{
    $product = ProductList::findOrFail($id);

    $validated = $request->validate([
        'product_name' => ['required', 'string', 'max:150'],
        'category'     => ['required', 'string', 'max:100'],
        'description'  => ['required', 'string'],
        'price'        => ['required', 'numeric'],
        'model'        => ['required', 'string', 'max:100'],
        'make'         => ['required', 'string', 'max:100'],
        'location'     => ['required', 'string', 'max:100'],
        'type'         => ['required', 'string', 'max:100'],
        'images.*'     => ['nullable', 'image', 'mimes:jpg,jpeg,png,webp', 'max:4096'],
    ]);

    $product->update($validated);

    if ($request->hasFile('images')) {
        foreach ($request->file('images') as $image) {
            $path = $image->store('img/uploads/products', 'public');
            $product->images()->create([
                'product_images' => 'storage/' . $path,
            ]);
        }
    }

    return redirect()
        ->route('admin.products.index')
        ->with('status', 'Product updated successfully.');
}

public function deleteProductImage($id)
{
    $image = \App\Models\ProductImage::findOrFail($id);
    $image->delete();

    return response()->json(['message' => 'Image deleted']);
}

public function bannersIndex()
{
    $banners = Banner::orderBy('position')->latest()->get();

    return view('admin.html.banners', compact('banners'));
}

public function editBanner(Banner $banner)
{
    return view('admin.html.edit-banner', compact('banner'));
}

public function updateBanner(Request $request, Banner $banner)
{
    $validated = $request->validate([
        'title'         => ['required', 'string', 'max:50'],
        'banner_desc'   => ['nullable', 'string', 'max:255'],
        'banner_image'  => ['nullable', 'image', 'max:2048'],
        'banner_video'  => ['nullable', 'file', 'mimes:mp4', 'max:153600'],
        'position'      => ['nullable', 'integer'],
        'is_display'    => ['required', 'in:YES,NO'],
    ]);

    if ($request->hasFile('banner_image')) {
        $file     = $request->file('banner_image');
        $filename = time().'_'.$file->getClientOriginalName();
        $file->move(public_path('img/uploads/banners'), $filename);
        $validated['banner_image'] = $filename;
    } else {
        unset($validated['banner_image']);
    }

    if ($request->hasFile('banner_video')) {
        $video     = $request->file('banner_video');
        $videoName = time().'_'.$video->getClientOriginalName();
        $video->move(public_path('img/uploads/banners'), $videoName);
        $validated['banner_video'] = $videoName;
    } else {
        unset($validated['banner_video']);
    }

    $banner->update($validated);

    return redirect()
        ->route('admin.banners.index')
        ->with('status', 'Banner updated successfully.');
}
public function categoriesIndex()
{
    $categories = Category::where('cat_delete_flag', 0)
        ->orderBy('category_position')
        ->get();

    return view('admin.html.categories', compact('categories'));
}

public function editCategory(Category $category)
{
    return view('admin.html.edit-category', compact('category'));
}

public function updateCategory(Request $request, Category $category)
{
    $validated = $request->validate([
        'category_name'     => ['required', 'string', 'max:100'],
        'category_image'    => ['nullable', 'image', 'max:2048'],
        'category_position' => ['nullable', 'integer'],
        'is_display'        => ['required', 'in:YES,NO'],
    ]);

    if ($request->hasFile('category_image')) {
        $file     = $request->file('category_image');
        $filename = time().'_'.$file->getClientOriginalName();
        $file->move(public_path('img/uploads/categories'), $filename);
        $validated['category_image'] = $filename;
    } else {
        unset($validated['category_image']);
    }

    $category->update($validated);

    return redirect()
        ->route('admin.categories.index')
        ->with('status', 'Category updated successfully.');
}

public function profile()
{
    $user = Auth::user();

    return view('admin.html.profile', compact('user'));
}
public function updateProfile(Request $request)
{
    $user = Auth::user();

    $validated = $request->validate([
        'name'          => ['required', 'string', 'max:40'],
        'mobile'        => ['required', 'string', 'max:20'],
        'profile_photo' => ['nullable', 'image', 'max:2048'],
    ]);

    if ($request->hasFile('profile_photo')) {
        $file     = $request->file('profile_photo');
        $filename = time().'_'.$file->getClientOriginalName();
        $file->move(public_path('img/uploads/profile'), $filename);
        $validated['user_profile_image'] = 'img/uploads/profile/'.$filename;
    }

    unset($validated['profile_photo']);

    $user->update($validated);

    return redirect()
        ->route('admin.profile')
        ->with('status', 'Profile updated successfully.');
}

public function updatePassword(Request $request)
{
    $user = Auth::user();

    $validated = $request->validate([
        'current_password'          => ['required'],
        'new_password'               => ['required', 'min:6', 'confirmed'],
    ]);

    if (!Hash::check($validated['current_password'], $user->password)) {
        return back()->withErrors(['current_password' => 'Current password is incorrect.']);
    }

    $user->update([
        'password' => Hash::make($validated['new_password']),
    ]);

    return redirect()
        ->route('admin.profile')
        ->with('status', 'Password updated successfully.');
}

public function logout(Request $request)
{
    Auth::logout();

    $request->session()->invalidate();
    $request->session()->regenerateToken();

    return redirect()->route('login.show');
}
public function storeCategory(Request $request)
{
    $validator = \Illuminate\Support\Facades\Validator::make($request->all(), [
        'category_name'     => ['required', 'string', 'max:100'],
        'category_position' => ['nullable', 'integer'],
        'category_image'    => ['nullable', 'image', 'mimes:jpeg,png', 'max:2048'],
    ]);

    if ($validator->fails()) {
        return response()->json(['errors' => $validator->errors()], 422);
    }

    $validated = $validator->validated();

    if ($request->hasFile('category_image')) {
        $file     = $request->file('category_image');
        $filename = time().'_'.$file->getClientOriginalName();
        $file->move(public_path('img/uploads/categories'), $filename);
        $validated['category_image'] = $filename;
    } else {
        $validated['category_image'] = 'image1.png';
    }

    $validated['is_display'] = 'YES';
    $validated['cat_delete_flag'] = 0;

    Category::create($validated);

    return response()->json(['message' => 'Category created successfully.']);
}
public function updateUser(Request $request, User $user)
{
    $validated = $request->validate([
        'name'  => ['required', 'string', 'max:40'],
        'city'  => ['required', 'string', 'max:40'],
        'email' => ['required', 'email', 'max:100', 'unique:users,email,' . $user->id],
        'mobile' => ['required', 'string', 'max:20'],
    ]);

    $user->update($validated);

    return response()->json([
        'message' => 'User updated successfully.',
    ]);
}
public function storeProduct(Request $request)
{
    $validator = \Illuminate\Support\Facades\Validator::make($request->all(), [
        'product_name' => ['required', 'string', 'max:150'],
        'category_id' => ['required', 'exists:categories,id'],
        'price'        => ['required', 'numeric'],
        'model'        => ['required', 'string', 'max:100'],
        'make'         => ['required', 'string', 'max:100'],
        'location'     => ['required', 'string', 'max:100'],
        'type'         => ['required', 'string', 'max:100'],
        'description'  => ['required', 'string'],
        'images.*'     => ['nullable', 'image', 'mimes:jpg,jpeg,png,webp', 'max:4096'],
    ]);

    if ($validator->fails()) {
        return response()->json(['errors' => $validator->errors()], 422);
    }

    $validated = $validator->validated();

    // Required database fields
    $validated['user_id'] = auth()->id();          // or your logged-in user ID
    $validated['vendor_id'] = 1;                   // Change if required
    $validated['product_type'] = 1;                // 1 = New
    $validated['is_product_verified'] = 0;
    $validated['delete_flag'] = 1;
    $validated['is_display'] = 'YES';
    $validated['posted_date'] = now()->toDateString();
    $validated['post_expired_at'] = now()->addMonths(6)->toDateString();

    $product = ProductList::create($validated);

    if ($request->hasFile('images')) {
        foreach ($request->file('images') as $image) {

            $filename = time().'_'.$image->getClientOriginalName();

            $image->move(public_path('img/uploads/product_lists'), $filename);

            $product->images()->create([
                'product_images' => 'img/uploads/product_lists/'.$filename,
            ]);
        }
    }

    return response()->json([
        'message' => 'Product added successfully.'
    ]);
}
public function adminSettings()
{
    $settings = \App\Models\AdminSetting::first();
    return view('admin.html.settings-admin', compact('settings'));
}

public function updateAdminSettings(Request $request)
{
    $validated = $request->validate([
        'company_name'    => ['required', 'string', 'max:150'],
        'email'           => ['required', 'email'],
        'mobile'          => ['required', 'string', 'max:20'],
        'whatsapp_no'     => ['nullable', 'string', 'max:20'],
        'address'         => ['nullable', 'string'],
        'instagram_link'  => ['nullable', 'url'],
        'facebook_link'   => ['nullable', 'url'],
        'youtube_link'    => ['nullable', 'url'],
        'twitter_link'    => ['nullable', 'url'],
    ]);

    \App\Models\AdminSetting::first()->update($validated);

    return redirect()->route('admin.settings.admin')->with('status', 'Settings updated successfully.');
}

public function privacyPolicy()
{
    $settings = \App\Models\AdminSetting::first();
    return view('admin.html.settings-privacy', compact('settings'));
}

public function updatePrivacyPolicy(Request $request)
{
    $validated = $request->validate(['privacy_policy' => ['required', 'string']]);
    \App\Models\AdminSetting::first()->update($validated);
    return redirect()->route('admin.settings.privacy')->with('status', 'Privacy Policy updated.');
}

public function termsCondition()
{
    $settings = \App\Models\AdminSetting::first();
    return view('admin.html.settings-terms', compact('settings'));
}

public function updateTermsCondition(Request $request)
{
    $validated = $request->validate(['terms_conditions' => ['required', 'string']]);
    \App\Models\AdminSetting::first()->update($validated);
    return redirect()->route('admin.settings.terms')->with('status', 'Terms & Conditions updated.');
}

public function disclaimerSettings()
{
    $settings = \App\Models\AdminSetting::first();
    return view('admin.html.settings-disclaimer', compact('settings'));
}

public function updateDisclaimer(Request $request)
{
    $validated = $request->validate(['disclaimer' => ['required', 'string']]);
    \App\Models\AdminSetting::first()->update($validated);
    return redirect()->route('admin.settings.disclaimer')->with('status', 'Disclaimer updated.');
}

public function faqSettings()
{
    $faqs = \DB::table('faqs')->orderBy('position')->get();
    return view('admin.html.settings-faq', compact('faqs'));
}

public function storeFaq(Request $request)
{
    $validated = $request->validate([
        'type'     => ['required', 'in:USER,DRIVER'],
        'question' => ['required', 'string', 'max:255'],
        'answer'   => ['required', 'string'],
        'position' => ['nullable', 'integer'],
        'status'   => ['required', 'in:ACTIVE,INACTIVE'],
    ]);

    \DB::table('faqs')->insert(array_merge($validated, [
        'created_at' => now(),
        'updated_at' => now(),
    ]));

    return redirect()->route('admin.settings.faq')->with('status', 'FAQ added successfully.');
}

public function enquiriesIndex()
{
    $enquiries = \App\Models\ProductEnquiry::with(['user', 'product', 'vendor'])
        ->latest()
        ->paginate(15);

    return view('admin.html.enquiries', compact('enquiries'));
}

public function updateEnquiryStatus(Request $request, \App\Models\ProductEnquiry $enquiry)
{
    $validated = $request->validate([
        'status' => ['required', 'in:ENQUIRED,PROCESSING,CLOSED'],
    ]);

    $enquiry->update($validated);

    return response()->json([
        'message' => 'Status updated successfully.',
        'status'  => $enquiry->status,
    ]);
}



}
