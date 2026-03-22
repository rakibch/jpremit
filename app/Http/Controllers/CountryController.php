<?php

namespace App\Http\Controllers;

use App\Models\Country;
use App\Models\CountryPaymentType;
use App\Models\ServiceRate;
use Illuminate\Http\Request;

/**
 * @method hasMany(string $class, string $string, string $string1)
 */
class CountryController extends Controller
{
    /**
     * @return \Illuminate\Http\JsonResponse
     */
    public function fetchAllActiveCountries()
    {
        $allCountry = Country::where('active', 1)
            ->orderBy('name')
            ->get();

        return response()->json($allCountry);
    }

    /**
     * @return \Illuminate\Http\JsonResponse
     */
    public function fetchAllCountries()
    {
        $allCountry = Country::orderBy('name')->get();

        return response()->json($allCountry);
    }

    /**
     * @return \Illuminate\Http\JsonResponse
     */
    public function fetchCountryFacebookPages()
    {
        $facebookPages = Country::query()
            ->select('id', 'name', 'fb_url')
            ->whereNotNull('fb_url')
            ->orderBy('name')
            ->get();

        return response()->json($facebookPages);
    }

    /**
     * @param Request $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function updateCountryFacebookPage(Request $request)
    {
        try {
            Country::where('id', $request->c_id)
                ->update([
                    'fb_url' => $request->fb_url,
                ]);

            return response()->json([
                'status' => true,
                'message' => 'Record updated successfully.',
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
    public function deleteCountryFacebookPage($id)
    {
        try {
            Country::where('id', $id)
                ->update([
                    'fb_url' => NULL,
                ]);

            return response()->json([
                'status' => true,
                'message' => 'Record deleted successfully.',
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
    public function checkCountryStatus($id)
    {
        $countryStat = Country::where('id', $id)
            ->select('active')->first();

        return response()->json($countryStat);
    }

    /**
     * @param Request $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function updateCountryStatus(Request $request)
    {
        Country::where('id', $request->cId)
            ->update([
                'active' => $request->updateStatus,
            ]);

        return response()->json([
            'status' => true,
            'message' => 'Record updated successfully.'
        ]);
    }

    /**
     * @param $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function fetchCountryPaymentTypes()
    {
        $paymentTypes = CountryPaymentType::with('country')->get();

        return response()->json($paymentTypes);
    }

    /**
     * @param $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function fetchCountryPaymentType($id)
    {
        $paymentType = CountryPaymentType::where('id', $id)->first();

        return response()->json($paymentType);
    }

    /**
     * @param Request $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function upsertCountryPaymentType(Request $request)
    {
        try {
            CountryPaymentType::updateOrCreate([
                'id' => $request->id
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
    public function fetchCountryMaxAmount($id)
    {
        $maxPay = Country::where('id', $id)
            ->select('mra_ptrans', 'mra_pmonth', 'mxt_pyear')
            ->first();

        return response()->json($maxPay);
    }

    /**
     * @param $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function fetchCountryDetails($id)
    {
        $countryDetails = Country::where('id', $id)->first();

        return response()->json($countryDetails);
    }

    /**
     * @return \Illuminate\Http\JsonResponse
     */
    public function fetchCountryFxRates()
    {
        $cFxRates = Country::select('name as country', 'symbol', 'fx_rate', 'currency')
            ->whereNotNull('fx_rate')->get();

        return response()->json($cFxRates);
    }

    /**
     * @return \Illuminate\Http\JsonResponse
     */
    public function fetchCountryFxRatesExtended()
    {
        $cFxRates = Country::select(['name as country', 'currency', 'flag_url', 'fx_rate', 'acc_depo', 'cash_pick', 'wallet'])
            ->whereNotNull('fx_rate')->get();

        foreach ($cFxRates as $key => $value) {
            $fx_rate = ($value->currency === 'BDT') ? '' : $value->fx_rate;
            $flag_url = ($value->currency === 'BDT') ? asset('bd-pay-image/bd-mod.png') : $value->flag_url;
            $flag_url_bd_account_deposit = asset('bd-pay-image/bar.png');
            $flag_url_bd_cash_pickup = asset('bd-pay-image/bar2.png');
            $flag_url_bd_cash_wallet = asset('bd-pay-image/bar3.png');
            $newArray[] = [
                'country' => $value->country,
                'currency' => $value->currency,
                'flag_url' => $flag_url,
                'fx_rate' => $fx_rate,
                'payment_type_text' => '',
            ];
            if ($value->country === 'Bangladesh') {
                $newArray[] = [
                    'country' => $value->country,
                    'currency' => $value->currency,
                    'flag_url' => $flag_url_bd_account_deposit,
                    'fx_rate' => $value->acc_depo,
                    'payment_type_text' => '- Account Deposit',
                ];
                $newArray[] = [
                    'country' => $value->country,
                    'currency' => $value->currency,
                    'flag_url' => $flag_url_bd_cash_pickup,
                    'fx_rate' => $value->cash_pick,
                    'payment_type_text' => '- Cash Pick Up',
                ];
                $newArray[] = [
                    'country' => $value->country,
                    'currency' => $value->currency,
                    'flag_url' => $flag_url_bd_cash_wallet,
                    'fx_rate' => $value->wallet,
                    'payment_type_text' => '- Wallet(bKash, Nagad)',
                ];

            }
        }
        return response()->json($newArray);
    }

    /**
     * @param Request $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function fetchCountryFxRate(Request $request)
    {
        $cid = $request->recCountry;
        $paymentSelect = $request->selectPayment;

        $cFxRate = Country::where('id', $cid)
            ->select('symbol', $paymentSelect, 'currency', 'decimal_points')
            ->first();

        return response()->json($cFxRate);
    }

    /**
     * @param Request $request
     */
    public function storeCountryRate(Request $request)
    {
        try {
            Country::where('id', $request->c_id)
                ->update([
                    'fx_rate' => $request->fx_rate,
                    'acc_depo' => $request->acc_depo,
                    'cash_pick' => $request->cash_pick,
                    'wallet' => $request->wallet,
                    'home_del' => $request->home_del,
                    'card_pay' => $request->card_pay,
                    'insta_bank' => $request->insta_bank,
                ]);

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
     * @param Request $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function storeCountryServiceRate(Request $request)
    {
        $recExist = ServiceRate::where('country_id', $request->country_id)
            ->where('payment_type', $request->payment_type)
            ->where('range_from', $request->range_from)
            ->where('range_to', $request->range_to)->first();

        if (!empty($recExist)) {
            ServiceRate::where('country_id', $request->country_id)
                ->where('payment_type', $request->payment_type)
                ->where('range_from', $request->range_from)
                ->where('range_to', $request->range_to)
                ->update([
                    'service_fee' => $request->service_fee
                ]);

            return response()->json([
                'message' => 'Record updated successfully.'
            ]);
        } else {
            $recCol = new ServiceRate;
            $recCol->country_id = $request->country_id;
            $recCol->payment_type = $request->payment_type;
            $recCol->range_from = $request->range_from;
            $recCol->range_to = $request->range_to;
            $recCol->service_fee = $request->service_fee;
            $recCol->save();

            return response()->json([
                'message' => 'Record saved successfully.'
            ]);
        }
    }

    /**
     * @param $id
     */
    public function deleteServiceRate($id)
    {
        ServiceRate::destroy($id);
    }

    /**
     * @param Request $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function individualServiceFee(Request $request)
    {
        $recExist = ServiceRate::where('country_id', $request->country_id)
            ->where('payment_type', $request->payment_type)->orderBy('range_from')->get();

        return response()->json($recExist);
    }

    /**
     * @param Request $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function serviceFeeCheck(Request $request)
    {
        $userServiceFee = ServiceRate::where('country_id', $request->country_id)
            ->where('payment_type', $request->payment_type)
            ->where('range_from', '<=', $request->send_amount)
            ->where('range_to', '>=', $request->send_amount)
            ->select('service_fee')
            ->first();

        return response()->json($userServiceFee);
    }

    /**
     * @return \Illuminate\Http\JsonResponse
     */
    public function fetchCountryFlyers()
    {
        $query = Country::query();
        $query->select('id', 'name', 'flyer_url','updated_at');
        $query->whereNotNull('flyer_url');
        $countryFlyers = $query->get();

        return response()->json($countryFlyers);
    }

    /**
     * @param $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function deleteCountryFlyers($id)
    {
        $country = Country::find($id);

        $country->removeUploadsFile($country->flyer_url);

        $country->flyer_url = Null;
        $country->update();

        return response()->json([
            'status' => true,
            'message' => 'Record deleted successfully.',
        ]);
    }

    /**
     * @return \Illuminate\Database\Eloquent\Relations\BelongsTo
     */
    public function countryPaymentTypes()
    {
        return $this->hasMany(CountryPaymentType::class, 'id', 'id');
    }
}
