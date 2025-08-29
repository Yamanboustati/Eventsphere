<?php

namespace App\Services;

use App\Models\AcountPromotionOrder;
use Spatie\Permission\Models\Permission;
use Illuminate\Container\Attributes\Auth;
use Illuminate\Support\Facades\Storage;

class UserService
{

    public function show()
    {
        $user = auth()->user();

        return $user;
    }

    public function update($request)
    {
        $user = auth()->user();

        if ($request->hasFile('profile_photo')) {
            if ($user->profile_photo) {
                Storage::disk('public')->delete($user->profile_photo);
            }

            $user->profile_photo = $request->file('profile_photo')->store('profile_photos', 'public');
        }

        $user->first_name = $request->first_name ?? $user->first_name;
        $user->last_name = $request->last_name ?? $user->last_name;
        $user->phone_number = $request->phone_number ?? $user->phone_number;
        $user->longitude = $request->longitude ?? $user->longitude;
        $user->latitude = $request->latitude ?? $user->latitude;

        $user->save();

        return $user;
    }

    public function delete()
    {
        $user = auth()->user();
        if ($user->profile_photo) {
            Storage::disk('public')->delete($user->profile_photo);
        }
        $user->tokens()->delete();
        $user->delete();
    }
}
