<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Ticket extends Model
{
    protected $fillable = ['event_id', 'type', 'price', 'quantity', 'available_from', 'available_until'];

    public function event()
    {
        return $this->belongsTo(Event::class);
    }


    public function bookingTickets()
{
    return $this->hasMany(BookingTicket::class);
}

}

