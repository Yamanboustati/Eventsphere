<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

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
    public function category()
    {
        return $this->belongsTo(Category::class, 'category_id');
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
    
}
