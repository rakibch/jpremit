<?php

namespace App\Http\Controllers;

use App\Models\BlackCard;

class BlackCardController extends Controller
{
    /**
     * @return \Illuminate\Http\JsonResponse
     */
    public function index()
    {
        $blackCard = BlackCard::where('status', 1)->first();

        return response()->json($blackCard);
    }
}
