<?php

namespace App\Http\Controllers;

use App\Http\Requests\ForeignExchangeRateRequest;
use App\Models\ForeignExchangeRate;
use Illuminate\Http\Request;

class ForeignExchangeRateController extends Controller
{
    /**
     * @param $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function index()
    {
        $data = ForeignExchangeRate::first();
        return response()->json($data);
    }

    /**
     * @param Request $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function store(ForeignExchangeRateRequest $request)
    {
        $inputs = $request->all();

        try {
            $model = ForeignExchangeRate::first();
            $model->updated_at = now();
            $model->update($inputs);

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
}
