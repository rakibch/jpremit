<?php

namespace App\Models;

use App\Common\Loggable;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

/**
 * @method static where(string $string, int $int)
 */
class BlackCard extends Model
{
    use HasFactory, Loggable;

    /**
     * The attributes that are mass assignable.
     *
     * @var string[]
     */
    protected $fillable = [
        'benef_card_en',
        'benef_card_ja',
        'benef_card_cn',
        'auto_transact_en	',
        'auto_transact_ja',
        'auto_transact_cn',
        'use_at_atm_en',
        'use_at_atm_ja',
        'use_at_atm_cn',
        'status',
    ];

    /**
     * The name that will be used when log this model. (optional)
     *
     * @var boolean
     */
    public static $logName = 'black-card';
}
