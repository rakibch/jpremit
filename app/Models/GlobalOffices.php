<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class GlobalOffices extends Model
{
    use HasFactory;
    protected $table = 'global_office_addresses';

    protected $fillable = [
        'office_name',
        'address',
        'phone_mobile',
        'email',
        'fax',
        'coordination',
    ];


}
