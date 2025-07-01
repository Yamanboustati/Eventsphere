<?php

namespace App\Services;

use App\Models\User;
use App\Models\Wallet;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Mail;
use Carbon\Carbon;

class AuthService
{
    public function register(array $data)
    {
        $otp = rand(100000, 999999);

        $user = User::create([
            'first_name' => $data['first_name'],
            'last_name' => $data['last_name'],
            'role' => 'user',
            'email' => $data['email'],
            'phone_number' => $data['phone_number'],
            'password' => Hash::make($data['password']),
            'otp_code' => $otp,
            'otp_expires_at' => Carbon::now()->addMinutes(10),
        ]);

        
        $user->assignRole('user');

        Wallet::create(['user_id' => $user->id]);

        Mail::raw("Your OTP code is: $otp", function ($message) use ($user) {
            $message->to($user->email)
                ->subject('Email Verification OTP');
        });

        return $user;
    }


    public function verifyOtp(string $email, string $otp_code)
    {
        $user = User::where('email', $email)
            ->where('otp_code', $otp_code)
            ->where('otp_expires_at', '>', Carbon::now())
            ->first();


        if (!$user) {
            return null;
        }

        $user->update([
            'is_verified' => true,
            'otp_code' => null,
            'otp_expires_at' => null,
        ]);


        $token = $user->createToken('auth_token')->plainTextToken;

        return ['user' => $user, 'token' => $token];
    }

    public function login(string $email, string $password)
    {
        $user = User::where('email', $email)->first();

        if (!$user || !Hash::check($password, $user->password)) {
            return null;
        }

     

        $user->tokens()->delete();


        $token = $user->createToken('auth_token')->plainTextToken;

        return ['user' => $user, 'token' => $token];
    }


    public function resendOtp(string $email)
    {
        $user = User::where('email', $email)->first();

        if (!$user) {
            return null;
        }

        if ($user->is_verified) {
            return 'already_verified';
        }


        $newOtp = rand(100000, 999999);

        $user->update([
            'otp_code' => $newOtp,
            'otp_expires_at' => Carbon::now()->addMinutes(10),
        ]);


        Mail::raw("Your new OTP code is: $newOtp", function ($message) use ($user) {
            $message->to($user->email)
                ->subject('Email Verification OTP');
        });

        return $user;
    }


    public function requestPasswordReset(string $email)
    {
        $user = User::where('email', $email)->first();

        if (!$user) {
            return null;
        }

        $otp = rand(100000, 999999);

        $user->update([
            
            'otp_code' => $otp,
            'otp_expires_at' => Carbon::now()->addMinutes(10),
        ]);

        Mail::raw("Your password reset OTP code is: $otp", function ($message) use ($user) {
            $message->to($user->email)
                ->subject('Password Reset OTP');
        });

        return $user;


    }

    public function verifyResetOtp(string $email, string $otp_code)
    {
        $user = User::where('email', $email)
            ->where('otp_code', $otp_code)
            ->where('otp_expires_at', '>', Carbon::now())
            ->first();

        return $user;
    }


    public function resetPassword(string $email, string $otp_code, string $newPassword)
    {
        $user = User::where('email', $email)
            ->where('otp_code', $otp_code)
            ->where('otp_expires_at', '>', Carbon::now())
            ->first();

        if (!$user) {
            return null;
        }


        $user->update([
            'password' => Hash::make($newPassword),
            'otp_code' => null,
            'otp_expires_at' => null,
        ]);


        $token = $user->createToken('auth_token')->plainTextToken;

        return ['user' => $user, 'token' => $token];
    }


    public function logout($user)
    {
        $user->currentAccessToken()->delete();
    }
}
