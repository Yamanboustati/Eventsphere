<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Order extends Model
{
    protected $fillable = [
        'owner_id',
        'service_id',
        'cost',
        'status',
        'payment_status',
    ];

    public function owner()
    {
        return $this->belongsTo(User::class, 'owner_id');
    }

    public function service()
    {
        return $this->belongsTo(Service::class);
    }

    public function products()
    {
        return $this->hasMany(OrderProduct::class);
    }

    public function eventService()
    {
        return $this->hasOne(EventService::class);
    }

  
}
