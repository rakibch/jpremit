<?php

namespace App\Models;

use App\Common\Loggable;
use Illuminate\Database\Eloquent\Factories\HasFactory;

/**
 * @method static where(string $string, $id)
 * @method static orderBy(string $string)
 * @method static findOrFail(int $id)
 * @method static find($id)
 */
class News extends BaseModel
{
    use HasFactory, Loggable;

    /**
     * The attributes that are mass assignable.
     *
     * @var string[]
     */
    protected $fillable = [
        'lang',
        'date',
        'category',
        'title',
        'description',
        'image',
    ];

    /**
     * The name that will be used when log this model. (optional)
     *
     * @var boolean
     */
    public static $logName = 'news';
}
