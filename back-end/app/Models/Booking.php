<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Booking extends Model
{
    protected $fillable = [
        'user_id', 'event_id','cost',
        'qr_token','qr_code',
        'registration_code', 'status',
        'payment_status', 'cheked_in'
    ];

    public function user()
    {
        return $this->belongsTo(User::class);
    }

    public function event()
    {
        return $this->belongsTo(Event::class);
    }

   
    public function bookingTickets()
{
    return $this->hasMany(BookingTicket::class);
}

}
