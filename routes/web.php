<?php

use Illuminate\Support\Facades\Route;
use Illuminate\Http\Request;
use App\Http\Controllers\AuthController;
use App\Http\Controllers\ProfileController;
use App\Http\Controllers\AdminController;
use App\Http\Controllers\SiteController;

Route::get('/privacy-policy', [SiteController::class, 'privacyPolicy'])->name('site.privacy');
Route::get('/terms-conditions', [SiteController::class, 'termsConditions'])->name('site.terms');
Route::get('/faq', [SiteController::class, 'faq'])->name('site.faq');
Route::get('/disclaimer', [SiteController::class, 'disclaimer'])->name('site.disclaimer');
Route::get('/contact-us', [SiteController::class, 'contactUs'])->name('site.contact');

Route::get('/', function () {
    return view('slide1');
})->name('login');

Route::post('/login/send-otp', [AuthController::class, 'sendLoginOtp'])->name('login.sendOtp');

Route::get('/otp', function () {
    return view('slide2');
})->name('slide2');

Route::post('/otp/verify', [AuthController::class, 'verifyLoginOtp'])->name('otp.verify');
Route::post('/otp/resend', [AuthController::class, 'resendLoginOtp'])->name('otp.resend');

Route::get('/profile', function () {
    return view('slide3');
})->name('slide3');

Route::post('/profile/update', [ProfileController::class, 'update'])->name('profile.update');

Route::get('/welcome', [SiteController::class, 'slide4'])->name('slide4');

Route::get('/products', [SiteController::class, 'allProducts'])->name('products.all');

Route::get('/categories', [SiteController::class, 'allCategories'])->name('categories.all');

Route::get('/productspage', [SiteController::class, 'productPage']);

Route::get('/search-suggestions', [SiteController::class, 'searchSuggestions']);

Route::get('/become-vendor', [SiteController::class, 'becomeVendor']);

Route::post('/become-vendor', [SiteController::class, 'storeVendor']);

Route::get('/create-post', [SiteController::class, 'postPage'])->name('post.show');
Route::post('/create-post', [SiteController::class, 'storePost'])->name('post.store');

Route::get('/vendor/payment-success', [SiteController::class, 'vendorPaymentSuccess'])->name('vendor.payment.success');
Route::get('/vendor/payment-cancel', [SiteController::class, 'vendorPaymentCancel'])->name('vendor.payment.cancel');

Route::post('/logout', function (Request $request) {
    \Illuminate\Support\Facades\Auth::logout();
    $request->session()->invalidate();
    $request->session()->regenerateToken();
    return redirect()->route('login');
})->name('logout');

Route::post('/product/enquiry', [SiteController::class, 'storeEnquiry'])->name('product.enquiry');

Route::middleware('auth')->group(function () {
    Route::get('/edit-profile', [ProfileController::class, 'editProfilePage'])->name('editpro');
    Route::post('/edit-profile/update', [ProfileController::class, 'updateInfo'])->name('profile.updateInfo');
    Route::get('/enquiry-list', [SiteController::class, 'enquiryList'])->name('enquiry.list');

    Route::get('/my-posts', [SiteController::class, 'myPosts'])->name('myposts');
    Route::get('/edit-post/{id}', [SiteController::class, 'editPost'])->name('editpost');
    Route::post('/edit-post/{id}', [SiteController::class, 'updatePost'])->name('post.update');
});

Route::get('/login', [AuthController::class, 'showLogin'])->name('login.show');
Route::post('/login', [AuthController::class, 'login'])->name('login.submit');
Route::get('/register', [AuthController::class, 'showRegister'])->name('register');
Route::get('/forgot-password', [AuthController::class, 'showForgotPassword'])->name('password.request');

/*
|--------------------------------------------------------------------------
| Admin Routes (protected by auth middleware)
|--------------------------------------------------------------------------
*/
Route::middleware('auth')->group(function () {

    Route::get('/dashboard', [AdminController::class, 'index'])->name('dashboard');
    Route::get('/admin/vendors', [AdminController::class, 'vendorsIndex'])->name('admin.vendors.index');
    Route::put('/admin/users/{user}', [AdminController::class, 'updateUser'])->name('admin.users.update');

    Route::get('/admin/users/create', [AdminController::class, 'createUser'])->name('admin.users.create');
    Route::post('/admin/users', [AdminController::class, 'store'])->name('admin.users.store');
    Route::get('/admin/users', [AdminController::class, 'usersIndex'])->name('admin.users.index');
    Route::get('/admin/users/{user}', [AdminController::class, 'show'])->name('admin.users.show');

    Route::get('/admin/products', [AdminController::class, 'productsIndex'])->name('admin.products.index');
    Route::get('/admin/products/{id}/edit', [AdminController::class, 'editProduct'])->name('admin.products.edit');
    Route::put('/admin/products/{id}', [AdminController::class, 'updateProduct'])->name('admin.products.update');
    Route::post('/admin/products', [AdminController::class, 'storeProduct'])->name('admin.products.store');
    Route::delete('/admin/products/images/{id}', [AdminController::class, 'deleteProductImage'])->name('admin.products.images.delete');

    Route::get('/admin/banners', [AdminController::class, 'bannersIndex'])->name('admin.banners.index');
    Route::get('/admin/banners/{banner}/edit', [AdminController::class, 'editBanner'])->name('admin.banners.edit');
    Route::post('/admin/banners/{banner}/update', [AdminController::class, 'updateBanner'])->name('admin.banners.update');
    Route::post('/admin/banners', [AdminController::class, 'storeBanner'])->name('admin.banners.store');

    Route::get('/admin/categories', [AdminController::class, 'categoriesIndex'])->name('admin.categories.index');
    Route::get('/admin/categories/{category}/edit', [AdminController::class, 'editCategory'])->name('admin.categories.edit');
    Route::post('/admin/categories/{category}/update', [AdminController::class, 'updateCategory'])->name('admin.categories.update');
    Route::post('/admin/categories', [AdminController::class, 'storeCategory'])->name('admin.categories.store');
    Route::post('/admin/categories', [AdminController::class, 'storeCategory'])->name('admin.categories.store');

    Route::get('/admin/profile', [AdminController::class, 'profile'])->name('admin.profile');
    Route::put('/admin/profile/update', [AdminController::class, 'updateProfile'])->name('admin.profile.update');
    Route::put('/admin/profile/password', [AdminController::class, 'updatePassword'])->name('admin.profile.password');

   Route::post('/admin/logout', [AdminController::class, 'logout'])->name('admin.logout');

  Route::get('/admin/settings/admin', [AdminController::class, 'adminSettings'])->name('admin.settings.admin');
Route::get('/admin/settings/privacy', [AdminController::class, 'privacyPolicy'])->name('admin.settings.privacy');
Route::get('/admin/settings/terms', [AdminController::class, 'termsCondition'])->name('admin.settings.terms');
Route::get('/admin/settings/faq', [AdminController::class, 'faqSettings'])->name('admin.settings.faq');
Route::get('/admin/settings/disclaimer', [AdminController::class, 'disclaimerSettings'])->name('admin.settings.disclaimer');

Route::put('/admin/settings/admin', [AdminController::class, 'updateAdminSettings'])->name('admin.settings.admin.update');
Route::put('/admin/settings/privacy', [AdminController::class, 'updatePrivacyPolicy'])->name('admin.settings.privacy.update');
Route::put('/admin/settings/terms', [AdminController::class, 'updateTermsCondition'])->name('admin.settings.terms.update');
Route::put('/admin/settings/disclaimer', [AdminController::class, 'updateDisclaimer'])->name('admin.settings.disclaimer.update');

Route::post('/admin/faq', [AdminController::class, 'storeFaq'])->name('admin.faq.store');


Route::get('/admin/enquiries', [AdminController::class, 'enquiriesIndex'])->name('admin.enquiries.index');
Route::put('/admin/enquiries/{enquiry}/status', [AdminController::class, 'updateEnquiryStatus'])->name('admin.enquiries.status.update');


});