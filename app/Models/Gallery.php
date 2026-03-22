<?php

namespace App\Models;

use App\Common\Loggable;
use Illuminate\Database\Eloquent\Factories\HasFactory;

/**
 * @method static find($id)
 * @method static select(string $string)
 * @method static where(string $string, $album)
 */
class Gallery extends BaseModel
{
    use HasFactory, Loggable;

    /**
     * The attributes that are mass assignable.
     *
     * @var string[]
     */
    protected $fillable = [
        'file_id',
        'album_name',
        'image_url',
        'image_title',
    ];

    /**
     * The name that will be used when log this model. (optional)
     *
     * @var boolean
     */
    public static $logName = 'gallery';
}
