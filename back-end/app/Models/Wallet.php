<?php

namespace App\Models;

use Database\Factories\WalletFactory;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Wallet extends Model
{
    /** @use HasFactory<WalletFactory> */
    use HasFactory;


    protected $fillable = ['balance', 'user_id', 'loyalty_points'];
    public function user()
    {
        return $this->belongsTo(User::class);
    }
}
