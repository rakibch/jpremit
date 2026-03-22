<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

class ForeignExchangeRateRequest extends FormRequest
{
    /**
     * Determine if the user is authorized to make this request.
     *
     * @return bool
     */
    public function authorize()
    {
        return true;
    }

    /**
     * Get the validation rules that apply to the request.
     *
     * @return array
     */
    public function rules()
    {
        return [
            'tts_buy' => 'required|numeric',
            'tts_sell' => 'required|numeric',
            'usd_buy' => 'required|numeric',
            'usd_sell' => 'required|numeric',
        ];
    }
}
