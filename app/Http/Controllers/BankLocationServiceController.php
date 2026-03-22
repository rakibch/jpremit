<?php

namespace App\Http\Controllers;

use App\Models\BankLocationService;
use Illuminate\Http\Request;

class BankLocationServiceController extends Controller
{
    /**
     * @return \Illuminate\Http\JsonResponse
     */
    public function fetchBankServices()
    {
        $bankServices = BankLocationService::with('country')
            ->orderBy('country_id')
            ->get();

        return response()->json($bankServices);
    }

    /**
     * @param $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function fetchBankService(Request $request)
    {
        $id = $request->id;
        $lang = $request->lang;

        $accDepo = BankLocationService::where('country_id', $id)
            ->where('payment_type', 'acc_depo')
            ->select('bank_service')
            ->get();

        $cashPick = BankLocationService::where('country_id', $id)
            ->where('payment_type', 'cash_pick')
            ->select('bank_service')
            ->get();

        $wallet = BankLocationService::where('country_id', $id)
            ->where('payment_type', 'wallet')
            ->select('bank_service')
            ->get();

        $homeDel = BankLocationService::where('country_id', $id)
            ->where('payment_type', 'home_del')
            ->select('bank_service')
            ->get();

        $cardPay = BankLocationService::where('country_id', $id)
            ->where('payment_type', 'card_pay')
            ->select('bank_service')
            ->get();

        $instaBank = BankLocationService::where('country_id', $id)
            ->where('payment_type', 'insta_bank')
            ->select('bank_service')
            ->get();

        if($lang == 'vi' && $id==245)
        {
            if($accDepo[0]['bank_service']=='All Banks') {
                $accDepo[0]['bank_service'] = 'Tất cả ngân hàng';
            }
            if($homeDel[0]['bank_service']=='Agri Bank') {
                $homeDel[0]['bank_service'] = 'Toàn quốc';
            }
        }

        $bankService['acc_depo'] = $accDepo;
        $bankService['cash_pick'] = $cashPick;
        $bankService['wallet'] = $wallet;
        $bankService['home_del'] = $homeDel;
        $bankService['card_pay'] = $cardPay;
        $bankService['insta_bank'] = $instaBank;

        return response()->json($bankService);
    }

    /**
     * @param Request $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function upsertBankService(Request $request)
    {
        try {
            BankLocationService::updateOrCreate([
                'id' => $request->id,
            ],
                $request->all()
            );

            return response()->json([
                'status' => true,
                'message' => 'Record saved successfully.',
            ]);
        } catch (\Exception $exception) {
            return response()->json([
                'status' => false,
                'message' => $exception->getMessage(),
            ]);
        }
    }

    /**
     * @param $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function deleteBankService($id)
    {
        BankLocationService::destroy($id);

        return response()->json([
            'status' => true,
            'message' => 'Record deleted successfully.',
        ]);
    }
}
