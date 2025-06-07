<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Product extends Model
{
    protected $fillable=['name','service_id','price','photo','quantity','status'];
     

    public function service(){
       return  $this->belongsTo(Service::class);
    }
    
}
