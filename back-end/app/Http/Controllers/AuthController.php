<?php

namespace App\Http\Controllers;

use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use App\Models\Wallet;

use Illuminate\Support\Facades\Mail;
use Carbon\Carbon;
use Illuminate\Container\Attributes\Auth;
use Illuminate\Support\Facades\Auth as FacadesAuth;
use Illuminate\Validation\ValidationException;

class AuthController extends Controller
{
    public function register(Request $request)
    {
        try {
            $request->validate([
                'first_name' => 'required|string',
                'last_name' => 'required|string',
                'email' => 'required|email|unique:users',
                'phone_number' => 'required|string|unique:users',
                'password' => 'required|string|min:8|confirmed',
            ]);

            $otp = rand(100000, 999999);

            $user = User::create([
                'first_name' => $request->first_name,
                'last_name' => $request->last_name,
                'role' => 'user',
                'email' => $request->email,
                'phone_number' => $request->phone_number,
                'password' => Hash::make($request->password),
                'otp_code' => $otp,
                'otp_expires_at' => Carbon::now()->addMinutes(10),
            ]);

            $user->assignRole('user');

            Wallet::create([
                'user_id' => $user->id
            ]);

            Mail::raw("Your OTP code is: $otp", function ($message) use ($user) {
                $message->to($user->email)
                    ->subject('Email Verification OTP');
            });

            return response()->json(['message' => 'OTP sent to your email.'], 200);
        } catch (\Exception $e) {
            return response()->json(['error' => 'Error during registration: ' . $e->getMessage()], 500);
        }
    }
    public function verifyOtp(Request $request)
    {
        try {
            $request->validate([
                'email' => 'required|email',
                'otp_code' => 'required|digits:6',
            ]);

            $user = User::where('email', $request->email)
                ->where('otp_code', $request->otp_code)
                ->where('otp_expires_at', '>', Carbon::now())
                ->first();

            if (!$user) {
                return response()->json(['message' => 'Invalid or expired OTP.'], 401);
            }

            $user->update([
                'is_verified' => true,
                'otp_code' => null,
                'otp_expires_at' => null,
            ]);


            $token = $user->createToken('auth_token')->plainTextToken;

            return response()->json([
                'message' => 'Email verified successfully.',
                'access_token' => $token,
                'token_type' => 'Bearer',
                'user' => $user,
            ], 200);
        } catch (\Exception $e) {
            return response()->json(['error' => 'Error during OTP verification: ' . $e->getMessage()], 500);
        }
    }


    public function login(Request $request)
    {
        try {
            $request->validate([
                'email' => 'required|email',
                'password' => 'required|string',
            ]);

            $user = User::where('email', $request->email)->first();

            if (!$user || !Hash::check($request->password, $user->password)) {
                return response()->json([
                    'message' => 'Invalid credentials'
                ], 401);
            }

            // if (!$user->is_verified) {
            //     return response()->json([
            //         'message' => 'Email not verified'
            //     ], 403);
            // }

            // if ($user->tokens->isNotEmpty()) {
            //     return response()->json([
            //         'message' => 'You are already logged in.',
            //     ], 401);
            // }

            $user->tokens->each(function ($token) {
                $token->delete();
            });

            $token = $user->createToken('auth_token')->plainTextToken;

            return response()->json([
                'message' => 'Login successful',
                'access_token' => $token,
                'token_type' => 'Bearer',
                'user' => $user
            ]);
        } catch (\Exception $e) {
            return response()->json(['error' => 'Error during login: ' . $e->getMessage()], 500);
        }
    }

    public function resendOtp(Request $request)
    {
        try {
            $request->validate([
                'email' => 'required|email',
            ]);

            $user = User::where('email', $request->email)->first();

            if (!$user) {
                return response()->json(['message' => 'User not found.'], 404);
            }

            if ($user->is_verified) {
                return response()->json(['message' => 'Email already verified.'], 400);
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

            return response()->json(['message' => 'New OTP sent to your email.'], 200);
        } catch (\Exception $e) {
            return response()->json(['error' => 'Error while resending OTP: ' . $e->getMessage()], 500);
        }
    }

    public function requestPasswordReset(Request $request)
    {
        try {
            $request->validate([
                'email' => 'required|email',
            ]);

            $user = User::where('email', $request->email)->first();

            if (!$user) {
                return response()->json(['message' => 'User not found.'], 404);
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

            return response()->json(['message' => 'OTP sent to your email for password reset.'], 200);
        } catch (\Exception $e) {
            return response()->json(['error' => 'Error during password reset request: ' . $e->getMessage()], 500);
        }
    }

    public function verifyResetOtp(Request $request)
    {
        try {
            $request->validate([
                'email' => 'required|email',
                'otp_code' => 'required|digits:6',
            ]);

            $user = User::where('email', $request->email)
                ->where('otp_code', $request->otp_code)
                ->where('otp_expires_at', '>', Carbon::now())
                ->first();

            if (!$user) {
                return response()->json(['message' => 'Invalid or expired OTP.'], 401);
            }

            return response()->json(['message' => 'OTP verified. You can now reset your password.'], 200);
        } catch (\Exception $e) {
            return response()->json(['error' => 'Error during OTP verification for password reset: ' . $e->getMessage()], 500);
        }
    }

    public function resetPassword(Request $request)
    {
        try {
            $request->validate([
                'email' => 'required|email',
                'otp_code' => 'required|digits:6',
                'password' => 'required|string|min:8|confirmed',
            ]);

            $user = User::where('email', $request->email)
                ->where('otp_code', $request->otp_code)
                ->where('otp_expires_at', '>', Carbon::now())
                ->first();

            if (!$user) {
                return response()->json(['message' => 'Invalid or expired OTP.'], 401);
            }

            $user->update([
                'password' => Hash::make($request->password),
                'otp_code' => null,
                'otp_expires_at' => null,
            ]);

            // Create token after password reset
            $token = $user->createToken('auth_token')->plainTextToken;

            return response()->json([
                'message' => 'Password successfully reset.',
                'access_token' => $token,
                'token_type' => 'Bearer',
                'user' => $user,
            ], 200);
        } catch (\Exception $e) {
            return response()->json(['error' => 'Error during password reset: ' . $e->getMessage()], 500);
        }
    }


    public function logout(Request $request)
    {
        try {
            $request->user()->currentAccessToken()->delete();
            return response()->json(['message' => 'Logged out successfully.'], 200);
        } catch (\Exception $e) {
            return response()->json(['error' => 'Error during logout: ' . $e->getMessage()], 500);
        }
    }
}
