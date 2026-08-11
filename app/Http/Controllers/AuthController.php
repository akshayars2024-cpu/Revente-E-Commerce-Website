<?php

namespace App\Http\Controllers;

use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Mail;

class AuthController extends Controller
{
    public function sendLoginOtp(Request $request)
    {
        $request->validate(['email' => 'required|email']);

        $user = User::firstOrCreate(
            ['email' => $request->email],
            [
                'name' => explode('@', $request->email)[0],
                'mobile' => '',
                'user_type' => 'USER',
                'user_status' => 'ACTIVE',
                'user_last_login_at' => now(),
                'device_type' => 'WEBSITE',
            ]
        );

        $otp = 1234;
        $user->update(['otp' => $otp, 'is_otp_verified' => 0]);

        Mail::raw("Your Revente OTP is: {$otp}", function ($message) use ($user) {
            $message->to($user->email)->subject('Your OTP Code');
        });

        session(['otp_user_id' => $user->id]);

        return response()->json(['status' => 'success', 'redirect' => route('slide4')]);
    }

    public function verifyLoginOtp(Request $request)
    {
        $request->validate(['otp' => 'required|digits:4']);

        $user = User::find(session('otp_user_id'));

        if (!$user || (string) $user->otp !== (string) $request->otp) {
            return response()->json(['status' => 'error', 'message' => 'Invalid OTP.'], 422);
        }

        $user->update(['otp' => null, 'is_otp_verified' => 1, 'user_last_login_at' => now()]);
        Auth::login($user);

        $redirect = $user->is_profile_updated
            ? route('slide4')
            : route('slide3');

        return response()->json(['status' => 'success', 'redirect' => $redirect]);
    }

    public function resendLoginOtp(Request $request)
    {
        $user = User::find(session('otp_user_id'));

        if (!$user) {
            return response()->json(['status' => 'error', 'message' => 'Session expired.'], 422);
        }

        $otp = rand(1000, 9999);
        $user->update(['otp' => $otp]);

        Mail::raw("Your Revente OTP is: {$otp}", function ($message) use ($user) {
            $message->to($user->email)->subject('Your OTP Code');
        });

        return response()->json(['status' => 'success']);
    }

    /**
     * GET /login
     * Shows the admin login page.
     */
    public function showLogin()
    {
        return view('admin.html.login');
    }

    /**
     * POST /login
     * Handles admin login form submission.
     */
    public function login(Request $request)
    {
        $credentials = $request->validate([
            'email'    => ['required', 'email'],
            'password' => ['required'],
        ]);

        if (Auth::attempt($credentials, $request->boolean('remember'))) {
            $request->session()->regenerate();
            return redirect()->route('dashboard');
        }

        return back()
            ->withErrors(['email' => 'Invalid credentials.'])
            ->onlyInput('email');
    }

    /**
     * GET /register
     * Shows the registration page.
     */
    public function showRegister()
    {
        return view('admin.html.register');
    }

    /**
     * GET /forgot-password
     * Shows the forgot password page.
     */
    public function showForgotPassword()
    {
        return view('admin.html.forgot-password');
    }
}