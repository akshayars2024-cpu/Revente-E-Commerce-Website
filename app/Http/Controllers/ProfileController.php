<?php
namespace App\Http\Controllers;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
class ProfileController extends Controller
{
    public function update(Request $request)
    {
        $request->validate([
            'name'   => 'required|string|max:40',
            'email'  => 'required|email',
            'city'   => 'required|string|max:40',
            'mobile' => 'required|string|max:20',
        ]);
        $user = auth()->user();
        $user->update([
            'name'   => $request->name,
            'email'  => $request->email,
            'city'   => $request->city,
            'mobile' => $request->mobile,
            'is_profile_updated' => 1,
        ]);
        return response()->json(['status' => 'success', 'redirect' => route('slide4')]);
    }

    public function editProfilePage()
    {
        $user = auth()->user();
        return view('editpro', compact('user'));
    }

    public function updateInfo(Request $request)
    {
        $request->validate([
            'name'          => 'required|string|max:40',
            'mobile'        => 'required|string|max:20',
            'email'         => 'required|email|max:100',
            'profile_image' => 'nullable|image|max:2048', // max 2MB
        ]);

        $data = [
            'name'   => $request->name,
            'mobile' => $request->mobile,
            'email'  => $request->email,
            'is_profile_updated' => 1,
        ];

        if ($request->hasFile('profile_image')) {
            $path = $request->file('profile_image')->store('img/uploads/profile', 'public');
            $data['user_profile_image'] = 'storage/' . $path;
        }

        Auth::user()->update($data);

        return response()->json(['status' => 'success', 'redirect' => route('slide4')]);
    }
}