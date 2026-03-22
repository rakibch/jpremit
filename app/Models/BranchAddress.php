<?php

namespace App\Models;

use App\Common\Loggable;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

/**
 * @method static where(string $string, $bCountry)
 */
class BranchAddress extends Model
{
    use HasFactory, Loggable;

    /**
     * The attributes that are mass assignable.
     *
     * @var string[]
     */
    protected $fillable = [
        'country_id',
        'address',
        'phone_mobile',
        'email	',
        'fb_mlink',
        'fax',
        'line_zalo',
        'coordination',
    ];

    /**
     * The name that will be used when log this model. (optional)
     *
     * @var boolean
     */
    public static $logName = 'branch-address';

    /**
     * @return \Illuminate\Database\Eloquent\Relations\BelongsTo
     */
    public function country()
    {
        return $this->belongsTo(Country::class, 'country_id', 'id');
    }
}
