<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Ad extends Model
{
    /** @use HasFactory<\Database\Factories\AdFactory> */
    use HasFactory;

    protected $fillable = [
        'title',
        'description',
        'image',
        'advertisable_id',
        'advertisable_type'
    ];

    public function advertisable()
    {
        return $this->morphTo();
    }
}
