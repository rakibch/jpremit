<?php

namespace App\Models;

use App\Common\Loggable;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Support\Facades\Storage;

/**
 * @method static find($id)
 * @method static where(string $string, string $string1)
 */
class File extends BaseModel
{
    use HasFactory, Loggable;

    /**
     * The attributes that are mass assignable.
     *
     * @var string[]
     */
    protected $fillable = [
        'file',
        'file_url',
        'category',
        'name',
        'mime',
        'size',
    ];

    /**
     * @var string[]
     */
    protected $appends = [
        'url'
    ];

    /**
     * The name that will be used when log this model. (optional)
     *
     * @var boolean
     */
    public static $logName = 'file';

    /**
     * @return string|null
     */
    public function getUrlAttribute()
    {
        if (empty($this->file)) {
            return null;
        }

        return Storage::url($this->file);
    }
}
