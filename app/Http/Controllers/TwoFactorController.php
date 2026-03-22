<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
// use PragmaRX\Google2FALaravel\Google2FA;
use PragmaRX\Google2FAQRCode\Google2FA;
use Illuminate\Support\Facades\Auth;

class TwoFactorController extends Controller
{
    public function setup()
    {
        // $google2fa = app('pragmarx.google2fa');
        // $user = Auth::user();
        // $user->generateGoogle2FASecret();

        // $QR_Image = $google2fa->getQRCodeInline(
        //     config('app.name'),
        //     $user->email,
        //     $user->google2fa_secret
        // );

        // return response()->json(['QR_Image' => $QR_Image, 'secret' => $user->google2fa_secret]);
        $google2fa = new Google2FA();

        // Generate the secret key
        $secret = $google2fa->generateSecretKey();
    
        // Generate the QR code URL
        $qrCodeUrl = $google2fa->getQRCodeInline(
            config('app.name'),
            Auth::user()->email,
            $secret
        );
    
        return response()->json([
            'secret' => $secret,
            'QR_Image' => $qrCodeUrl,
        ]);
    }

    public function store(Request $request)
    {
        $request->validate(['secret' => 'required']);
        $user = Auth::user();
        $user->google2fa_secret = $request->input('secret');
        $user->save();

        return response()->json(['message' => '2FA enabled successfully']);
    }

    public function verify(Request $request)
    {
        $request->validate(['one_time_password' => 'required']);

        $google2fa = app('pragmarx.google2fa');
        $user = Auth::user();
        $valid = $google2fa->verifyKey($user->google2fa_secret, $request->input('one_time_password'));

        if ($valid) {
            $request->session()->put('2fa_verified', true);
            return response()->json(['message' => '2FA verification successful']);
        } else {
            return response()->json(['message' => 'Invalid verification code'], 422);
        }
    }
}
