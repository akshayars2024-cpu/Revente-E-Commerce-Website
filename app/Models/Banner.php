<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Banner extends Model
{
    protected $table = 'banners';

    protected $fillable = [
        'title',
        'banner_desc',
        'banner_image',
        'banner_video',
        'position',
        'is_display',
    ];
}