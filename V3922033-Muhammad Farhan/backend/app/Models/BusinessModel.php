<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class BusinessModel extends Model
{
    protected $table = 'businesses';
    protected $primaryKey = 'id';
    protected $allowedFields = [
        'storeName',
        'placeId',
        'address',
        'category',
        'phone',
        'googleUrl',
        'bizWebsite',
        'ratingText',
        'stars',
        'numberOfReviews',
        'coverPhoto',
        'latitude',
        'longitude',
        'scraped_at'
    ];

    protected $useTimestamps = false;
    protected $dateFormat = 'datetime';
    protected $createdField = 'scraped_at';
    protected $updatedField = '';
} 