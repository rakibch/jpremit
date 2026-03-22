<?php

namespace App\Http\Controllers;
use App\Models\Country;
class HomeController extends Controller
{
    /**
     * Logout
     *
     * @return \Illuminate\Contracts\Foundation\Application|\Illuminate\Http\RedirectResponse|\Illuminate\Routing\Redirector
     */
    public function logout()
    {
        return redirect('/');
    }
    public function getWalletValue()
    {
        $getChinaWalletValue = Country::select('wallet')->where('currency','CNY')->first();
        return response()->json($getChinaWalletValue);
    }
}
