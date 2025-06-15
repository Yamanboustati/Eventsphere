<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory; 
class Category extends Model
{   use HasFactory;
    
    protected $fillable=[
     'name','type','parent_id'
    ];
    public function parent(){
        return $this->belongsTo(Category::class,'parent_id');
    }
        public function children()
    {
        return $this->hasMany(Category::class, 'parent_id');
    }
   public function events()
    {
        return $this->hasMany(Event::class, 'category_id');
    }
       public function service()
    {
        return $this->hasMany(Service::class, 'category_id');
    }
}
