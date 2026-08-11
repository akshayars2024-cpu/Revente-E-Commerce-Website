<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class AdminSetting extends Model
{
    protected $table = 'admin_settings';

    protected $fillable = [
        'privacy_policy',
        'terms_conditions',
        'disclaimer',
        'about_us',
        'refund_policy',
        'name',
        'min_value',
        'max_value',
        'increment_value',
        'company_name',
        'email',
        'mobile',
        'instagram_link',
        'facebook_link',
        'youtube_link',
        'twitter_link',
        'whatsapp_no',
        'address',
    ];
}