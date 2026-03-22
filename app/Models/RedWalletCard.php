<?php

namespace App\Models;

use App\Common\Loggable;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

/**
 * @method static where(string $string, int $int)
 */
class RedWalletCard extends Model
{
    use HasFactory, Loggable;

    /**
     * The attributes that are mass assignable.
     *
     * @var string[]
     */
    protected $fillable = [
        'online_trans_en',
        'online_trans_ja',
        'online_trans_cn',
        'multi_benef_en',
        'multi_benef_ja',
        'multi_benef_cn',
        'use_multi_atm_en',
        'use_multi_atm_ja',
        'use_multi_atm_cn',
        'status',
    ];

    /**
     * The name that will be used when log this model. (optional)
     *
     * @var boolean
     */
    public static $logName = 'red-wallet-card';
}
