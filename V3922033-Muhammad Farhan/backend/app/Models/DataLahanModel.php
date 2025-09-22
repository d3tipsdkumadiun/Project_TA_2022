<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class DataLahanModel extends Model
{
    use HasFactory;

    protected $table = 'data_lahan';
    protected $primaryKey = 'id_lahan';

    protected $fillable = [
        'nama_lahan',
        'luas_lahan',
        'tanggal_tanam',
        'koordinat',
        'user_id',
    ];

    /**
     * Get the user that owns the lahan.
     */
    public function user()
    {
        return $this->belongsTo(User::class, 'user_id', 'id');
    }
} 