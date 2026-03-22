<?php

namespace App\Models;

use App\Common\Loggable;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

/**
 * @method static where(string $string, $id)
 * @method static updateOrCreate(array $array, array $all)
 * @method static get()
 */
class CountryPaymentType extends Model
{
    use HasFactory, Loggable;

    /**
     * The attributes that are mass assignable.
     *
     * @var string[]
     */
    protected $fillable = [
        'id',
        'account_deposit',
        'cash_pickup',
        'wallet',
        'home_delivery',
        'card_pay',
        'instant_bank_credit',
    ];

    /**
     * The name that will be used when log this model. (optional)
     *
     * @var boolean
     */
    public static $logName = 'country-payment-type';

    /**
     * The attributes that should be cast.
     *
     * @var array
     */
    protected $casts = [
        'account_deposit' => 'bool',
        'cash_pickup' => 'bool',
        'wallet' => 'bool',
        'home_delivery' => 'bool',
        'card_pay' => 'bool',
        'instant_bank_credit' => 'bool',
    ];

    /**
     * @return \Illuminate\Database\Eloquent\Relations\BelongsTo
     */
    public function country()
    {
        return $this->belongsTo(Country::class, 'id', 'id');
    }
}
