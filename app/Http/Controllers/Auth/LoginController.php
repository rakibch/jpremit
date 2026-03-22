<?php

namespace App\Http\Controllers\Auth;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use App\Models\User;
use Illuminate\Support\Facades\Hash;
use Illuminate\Contracts\Session\Session;
use Illuminate\Support\Facades\Validator;
use PragmaRX\Google2FAQRCode\Google2FA;

class LoginController extends Controller
{
    //
    //protected $google2fa;
    public function __construct()
    {
      //  $this->google2fa = app('pragmarx.google2fa');
    }

    public function login(Request $request)
    {
        $request->validate([
            'email' => 'required|email',
            'password' => 'required',
        ]);

        $credentials = $request->only('email', 'password');

        if (Auth::attempt($credentials)) {
            $request->session()->regenerate();
            return response()->json(
                ['msg'=>'authenticated']
            );
        }

        return back()->withErrors([
            'email' => 'The provided credentials do not match our records.',
        ]);
    }

    public function logout(Request $request)
    {
        Auth::logout();
        $request->session()->invalidate();
        $request->session()->regenerateToken();
        return redirect('/');
    }

    public function register(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'name' => 'required|string|max:255',
            'email' => 'required|string|email|max:255|unique:users',
            'password' => 'required|string|min:8|confirmed',
        ]);

        if ($validator->fails()) {
            return response()->json($validator->errors(), 422);
        }

        $user = User::create([
            'name' => $request->name,
            'email' => $request->email,
            'password' => Hash::make($request->password),
        ]);

        $token = $user->createToken('auth_token')->plainTextToken;
        Auth::login($user);

        return response()->json(['access_token' => $token, 'token_type' => 'Bearer']);
    }

    public function enable2FA(Request $request)
    {
        $request->validate([
            'user_id' => 'required|exists:users,id',
            'one_time_password' => 'required|digits:6',
            'google2fa_secret' => 'required|string',
        ]);

        $user = User::find($request->user_id);
        $valid = $this->google2fa->verifyKey($request->google2fa_secret, $request->one_time_password);

        if ($valid) {
            $user->google2fa_secret = $request->google2fa_secret;
            $user->save();
            return response()->json(['success' => true, 'message' => '2FA is enabled.']);
        }

        return response()->json(['success' => false, 'message' => 'Invalid OTP'], 422);
    }

}
