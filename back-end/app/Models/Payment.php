<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;

class Payment extends Model
{
    use HasFactory;

    protected $fillable = [
        'user_id',
        'order_id',
        'amount',
        'payment_status',
    ];

   
   
   
    public function user()
    {
        return $this->belongsTo(User::class);
    }

    
    public function order()
    {
        return $this->belongsTo(Order::class);
    }
    public function booking(){
        return $this->belongsTo(Booking::class);
    }

  
  
}
