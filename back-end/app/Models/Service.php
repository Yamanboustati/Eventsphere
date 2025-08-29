<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\Auth;

class Service extends Model
{
    protected $fillable = [
        'provider_id',
        'category_id',
        'name',
        'description',
         'longitude',
        'latitude',
        'is_available',
        'photo',

    ];
    protected $casts = [

        'is_available' => 'boolean',
    ];
    protected $appends = ['average_rating','is_favorited'];
     public function getIsFavoritedAttribute()
    {
        if (Auth::check()) {
            return $this->favorites()->where('user_id', Auth::id())->exists();
        }
        return false;
    }
       
    public function category()
    {
        return $this->belongsTo(Category::class, 'category_id');
    }
    public function provider()
    {
        return $this->belongsTo(User::class, 'provider_id');
    }

    public function ads()
    {
        return $this->morphMany(Ad::class, 'advertisable');
    }

 public function products(){
    return $this->hasMany(Product::class,'service_id');
 }
 public function favorites()
{
    return $this->morphMany(Favorite::class, 'favoritable');
}
public function reviews(){
    return $this->morphMany(Review::class,'reviewable');
}
public function getAverageRatingAttribute()
{
    return round($this->reviews()->avg('rating'), 2) ?? 0;
}


}
