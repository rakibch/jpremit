<?php

namespace App\Models;

use App\Common\Loggable;
use Illuminate\Database\Eloquent\Factories\HasFactory;

/**
 * @method static where(string $string, $c_id)
 * @method static select(string $string, string $string1, string $string2, string $string3)
 * @method static find($id)
 * @method whereNotNull(string $string)
 * @method get()
 * @method static orderBy(string $string)
 */
class Country extends BaseModel
{
    use HasFactory, Loggable;

    /**
     * The attributes that are mass assignable.
     *
     * @var string[]
     */
    protected $fillable = [
        'code',
        'name',
        'symbol',
        'currency',
        'active',
        'flag_url',
        'fb_url',
        'flyer_url',
        'fx_rate',
        'acc_depo',
        'cash_pick',
        'wallet',
        'home_del',
        'card_pay',
        'insta_bank',
        'tt_url',
        'tw_url',
        'yt_url',
        'insta_url',
        'mra_ptrans',
        'mra_pmonth',
        'decimal_points',
    ];

    /**
     * The name that will be used when log this model. (optional)
     *
     * @var boolean
     */
    public static $logName = 'country';

    /**
     * @return \Illuminate\Database\Eloquent\Relations\HasMany
     */
    public function branchAddresses()
    {
        return $this->hasMany(BranchAddress::class, 'country_id', 'id');
    }

    /**
     * @return \Illuminate\Database\Eloquent\Relations\HasMany
     */
    public function bankServices()
    {
        return $this->hasMany(BankLocationService::class, 'country_id', 'id');
    }
}
