<?php


namespace App\Models;


use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\Storage;

class BaseModel extends Model
{
    /**
     * @param $file_path
     */
    public function removeStorageFile($file_path)
    {
        if (Storage::exists($file_path)) {
            Storage::delete($file_path);
        }
    }

    /**
     * @param $file_path
     */
    public function removeUploadsFile($file_path)
    {
        if (file_exists($file_path)) {
            unlink($file_path);
        }
    }
}
