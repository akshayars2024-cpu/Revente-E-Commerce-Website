<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Category extends Model
{
    protected $table = 'categories';

    protected $fillable = [
        'category_name',
        'category_image',
        'category_position',
        'is_display',
        'cat_delete_flag',
    ];
}