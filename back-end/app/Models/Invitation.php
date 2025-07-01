<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Invitation extends Model
{
   protected $fillable=['event_id','guest_id','email','token','status',
   'type','responded_at','description','expires_at','qr_code'];
   public function event(){
    return $this->belongsTo(Event::class,'event_id');

   }
   public function guest(){
    return $this->belongsTo(User::class,'guest_id');
   }
}
