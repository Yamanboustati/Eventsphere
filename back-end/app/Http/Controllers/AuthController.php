<?php

namespace App\Http\Controllers;

use Exception;
use App\Http\Requests\RegisterRequest;
use App\Http\Requests\VerifyOtpRequest;
use App\Http\Requests\LoginRequest;
use App\Http\Requests\ResendOtpRequest;
use App\Http\Requests\RequestPasswordResetRequest;
use App\Http\Requests\VerifyResetOtpRequest;
use App\Http\Requests\ResetPasswordRequest;
use Illuminate\Http\Request;
use App\Services\AuthService;

class AuthController extends Controller
{
    private $authService;

    public function __construct(AuthService $authService)
    {
        $this->authService = $authService;
    }

    public function register(RegisterRequest $request)
    {
        try {
            $user = $this->authService->register($request->validated());

            return response()->json(['message' => 'OTP sent to your email.', 'user' => $user], 200);
        } catch (Exception $e) {
            return response()->json(['error' => 'Error during registration: ' . $e->getMessage()], 500);
        }
    }

    public function verifyOtp(VerifyOtpRequest $request)
    {
        try {
            $result = $this->authService->verifyOtp($request->email, $request->otp_code);

            if (!$result) {
                return response()->json(['message' => 'Invalid or expired OTP.'], 401);
            }

            return response()->json([
                'message' => 'Email verified successfully.',
                'access_token' => $result['token'],
                'token_type' => 'Bearer',
                'user' => $result['user'],
            ], 200);
        } catch (Exception $e) {
            return response()->json(['error' => 'Error during OTP verification: ' . $e->getMessage()], 500);
        }
    }

    public function login(LoginRequest $request)
    {
        try {
            $result = $this->authService->login($request->email, $request->password);

            if (!$result) {
                return response()->json(['message' => 'Invalid credentials'], 401);
            }

            return response()->json([
                'message' => 'Login successful',
                'access_token' => $result['token'],
                'token_type' => 'Bearer',
                'user' => $result['user'],
            ]);
        } catch (Exception $e) {
            return response()->json(['error' => 'Error during login: ' . $e->getMessage()], 500);
        }
    }

    public function resendOtp(ResendOtpRequest $request)
    {
        try {
            $result = $this->authService->resendOtp($request->email);

            if ($result === null) {
                return response()->json(['message' => 'User not found.'], 404);
            }
            if ($result === 'already_verified') {
                return response()->json(['message' => 'Email already verified.'], 400);
            }

            return response()->json(['message' => 'New OTP sent to your email.'], 200);
        } catch (Exception $e) {
            return response()->json(['error' => 'Error while resending OTP: ' . $e->getMessage()], 500);
        }
    }

    public function requestPasswordReset(RequestPasswordResetRequest $request)
    {
        try {
            $result = $this->authService->requestPasswordReset($request->email);

            if (!$result) {
                return response()->json(['message' => 'User not found.'], 404);
            }

            return response()->json(['message' => 'OTP sent to your email for password reset.'], 200);
        } catch (Exception $e) {
            return response()->json(['error' => 'Error during password reset request: ' . $e->getMessage()], 500);
        }
    }

    public function verifyResetOtp(VerifyResetOtpRequest $request)
    {
        try {
            $user = $this->authService->verifyResetOtp($request->email, $request->otp_code);

            if (!$user) {
                return response()->json(['message' => 'Invalid or expired OTP.'], 401);
            }

            return response()->json(['message' => 'OTP verified. You can now reset your password.'], 200);
        } catch (Exception $e) {
            return response()->json(['error' => 'Error during OTP verification for password reset: ' . $e->getMessage()], 500);
        }
    }

    public function resetPassword(ResetPasswordRequest $request)
    {
        try {
            $result = $this->authService->resetPassword($request->email, $request->otp_code, $request->password);

            if (!$result) {
                return response()->json(['message' => 'Invalid or expired OTP.'], 401);
            }

            return response()->json([
                'message' => 'Password successfully reset.',
                'access_token' => $result['token'],
                'token_type' => 'Bearer',
                'user' => $result['user'],
            ], 200);
        } catch (Exception $e) {
            return response()->json(['error' => 'Error during password reset: ' . $e->getMessage()], 500);
        }
    }

    public function logout(Request $request)
    {
        try {
            $this->authService->logout($request->user());
            return response()->json(['message' => 'Logged out successfully.'], 200);
        } catch (Exception $e) {
            return response()->json(['error' => 'Error during logout: ' . $e->getMessage()], 500);
        }
    }
}
