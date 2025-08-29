<?php

namespace App\Models;

use Carbon\Carbon;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\Auth;

class Event extends Model
{
    protected $fillable = [
        'owner_id',
        'category_id',
        'title',
        'description',
        'start_datetime',
        'end_datetime',
        'banner_image',
        'capacity',
        'is_charity',
        'status',
        'type',
         'longitude',
        'latitude',
    ];
    protected $casts = [
        'start_datetime' => 'datetime',
        'end_datetime' => 'datetime',
        'is_charity' => 'boolean',
    ];

      protected $appends = ['average_rating','is_favorited'];
     public function getIsFavoritedAttribute()
    {
        if (Auth::check()) {
            return $this->favorites()->where('user_id', Auth::id())->exists();
        }
        return false;
    }
        
       
    public function category (){
        return $this -> belongsTo(Category::class,'category_id');

    }
    public function owner()
    {
        return $this->belongsTo(User::class, 'owner_id');
    }
    public function ads()
    {
        return $this->morphMany(Ad::class, 'advertisable');
    }
    public function tickets(){
        return $this->hasMany(Ticket::class);
    }
    public function invitations(){
        return $this->hasMany(Invitation::class);
    }
    public function bookings()
{
    return $this->hasMany(Booking::class, 'event_id');
}

   public function getStartDatetimeAttribute($value)
{
    return $value ? Carbon::parse($value)->format('Y-m-d H:i') : null;
}

public function getEndDatetimeAttribute($value)
{
    return $value ? Carbon::parse($value)->format('Y-m-d H:i') : null;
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
 public function orders()
    {
        return $this->hasManyThrough(
            Order::class,
            EventService::class,
            'event_id', 
            'id',    
            'id',       
            'order_id'   
        );
    }
}
