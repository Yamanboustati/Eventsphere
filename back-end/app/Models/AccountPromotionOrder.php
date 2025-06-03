<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class AccountPromotionOrder extends Model
{
    protected $fillable = [
        'user_id',
        'personal_identity_card',
        'permission',
        'status'
    ];

    public function user()
    {
        return $this->belongsTo(User::class);
    }
}
