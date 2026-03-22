<?php

namespace App\Http\Controllers;

use App\Models\RedWalletCard;

class RedWalletCardController extends Controller
{
    /**
     * @return \Illuminate\Http\JsonResponse
     */
    public function index()
    {
        $redWallet = RedWalletCard::where('status', 1)->first();
        return response()->json($redWallet);
    }
}
