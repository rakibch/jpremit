<?php

namespace App\Models;

use App\Common\Loggable;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

/**
 * @method static get()
 * @method static findOrFail($id)
 * @method static orderBy(string $string)
 * @method static groupBy(string $string)
 * @method static select(string $string)
 */
class AgentAddress extends Model
{
    use HasFactory, Loggable;

    /**
     * The attributes that are mass assignable.
     *
     * @var string[]
     */
    protected $fillable = [
        'lang',
        'prefecture',
        'name',
        'address',
        'map_url',
        'phone',
    ];

    /**
     * The name that will be used when log this model. (optional)
     *
     * @var boolean
     */
    public static $logName = 'agent-address';
}
