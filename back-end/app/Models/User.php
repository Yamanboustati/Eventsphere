<?php

namespace App\Models;

use Database\Factories\UserFactory;
use Laravel\Sanctum\HasApiTokens;
// use Illuminate\Contracts\Auth\MustVerifyEmail;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Spatie\Permission\Traits\HasRoles;

class User extends Authenticatable
{
    /** @use HasFactory<UserFactory> */
    use HasFactory, Notifiable, HasApiTokens, HasRoles;

    /**
     * The attributes that are mass assignable.
     *
     * @var list<string>
     */
    protected $fillable = [
        'first_name',
        'last_name',
        'role',
        'profile_photo',
        'email',
        'password',
        'phone_number',
        'longitude',
        'latitude',
        'otp_code',
        'otp_expires_at',
        'is_verified',
    ];

    protected $appends = ['name', 'permissions'];

    /**
     * The attributes that should be hidden for serialization.
     *
     * @var list<string>
     */
    protected $hidden = [
        'password',
        'remember_token',
        'otp_code',
    ];

    /**
     * Get the attributes that should be cast.
     *
     * @return array<string, string>
     */
    protected function casts(): array
    {
        return [
            'email_verified_at' => 'datetime',
            'password' => 'hashed',
        ];
    }


    public function getNameAttribute()
    {
        return $this->first_name . ' ' . $this->last_name;
    }

    public function getPermissionsAttribute()
    {
        return $this->permissions()->pluck('name') ?? 'no-permissions';
    }

    public function wallet()
    {
        return $this->hasOne(Wallet::class);
    }
    public function services()
    {
        return $this->hasMany(Service::class, 'provider_id');
    }
    public function events()
    {
        return $this->hasMany(Event::class, 'owner_id');
    }

    public function friendships()
    {
        return $this->hasMany(Friendship::class, 'user_id');
    }
    public function friendof()
    {
        return $this->hasMany(Friendship::class, 'friend_id');
    }
    public function friends()
    {
        return $this->belongsToMany(User::class, 'friendships', 'user_id', 'friend_id')
            ->wherePivot('status', 'accepted');
    }
    public function invitations()
    {
        return $this->hasMany(Invitation::class, 'guest_id');
    }
    public function favorites(){
        return $this->hasMany(Favorite::class);
    }
public function favoriteEvents()
{
    return $this->favorites()
        ->where('favoritable_type', Event::class)
        ->with('favoritable')
        ->get()
        ->pluck('favoritable');
}

public function favoriteServices()
{
    return $this->favorites()
        ->where('favoritable_type', Service::class)
        ->with('favoritable')
        ->get()
        ->pluck('favoritable');
}
public function notifications()
{
    return $this->hasMany(Notification::class)->orderBy('created_at', 'desc');
}
 public function device()
    {
        return $this->hasOne(Device::class);
    }
}
