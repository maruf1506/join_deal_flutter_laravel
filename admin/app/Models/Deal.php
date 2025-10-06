<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;

class Deal extends Model
{
    use HasFactory;

    protected $fillable = [
        'title',
        'price',
        'deal_price',
        'required_members',
        'joined_members',
        'description',
        'start_at',
        'end_at',
        'image_url',
        'status',
    ];
}
