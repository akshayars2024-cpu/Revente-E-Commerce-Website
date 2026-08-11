<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class ProductList extends Model
{
    protected $table = 'product_lists';

protected $fillable = [
    'user_id',
    'vendor_id',
    'category_id',
    'product_name',
    'product_type',
    'price',
    'make',
    'model',
    'type',
    'location',
    'description',
    'posted_date',
    'post_expired_at',
    'is_product_verified',
    'is_display',
    'delete_flag',
];

    public function images()
    {
        return $this->hasMany(ProductImage::class, 'product_id');
    }
}