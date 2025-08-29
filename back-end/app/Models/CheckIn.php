<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class CheckIn extends Model
{
    protected $fillable=['user_id','event_id','booking_id','invitation_id','checked_id_at','owner_id'];
    public function user(){
       return $this->belongsTo(User::class);
    }
    public function event(){
       return $this->belongsTo(Event::class);
    }
    public function booking(){
     return   $this->belongsTo(Booking::class);
    }
    public function invitation(){
        return $this->belongsTo(Invitation::class);
    }
    public function owner(){
        return $this->belongsTo(User::class,'owner_id');
    }
    
}
