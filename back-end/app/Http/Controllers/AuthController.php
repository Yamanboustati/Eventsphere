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
use App\Models\Notification;
use Illuminate\Http\Request;
use App\Services\AuthService;
use App\Services\FcmService;

class AuthController extends Controller
{
    private $authService;

    public function __construct(AuthService $authService)
    {
        $this->authService = $authService;
    }

    public function register(RegisterRequest $request, FcmService $fcm)
{
    try {
        $user = $this->authService->register($request->validated());

        $lang = $request->header('Accept-Language') ?? 'en';

        $title_en = 'Welcome!';
        $message_en = 'Thanks for registering with us.';
        $title_ar = 'مرحبا!';
        $message_ar = 'شكراً لتسجيلك معنا.';

       
        Notification::create([
            'user_id' => $user->id,
            'title_en' => $title_en,
            'title_ar' => $title_ar,
            'message_en' => $message_en,
            'message_ar' => $message_ar,
            'seen' => false,
        ]);

       
        if ($user->device) {
            $fcm->sendToToken(
                $user->device->token,
                $lang === 'ar' ? $title_ar : $title_en,
                $lang === 'ar' ? $message_ar : $message_en
            );
        }

        return response()->json([
            'message' => __('messages.otp_sent'),
            'user' => $user
        ], 200);

    } catch (\Exception $e) {
        return response()->json([
            'error' => __('messages.error_registration', ['error' => $e->getMessage()])
        ], 500);
    }
}
    public function verifyOtp(VerifyOtpRequest $request)
    {
        try {
            $result = $this->authService->verifyOtp($request->email, $request->otp_code);

            if (!$result) {
                  return response()->json(['message' => __('messages.invalid_otp')], 401);
            }

            return response()->json([
                   'message' => __('messages.email_verified'),
                'access_token' => $result['token'],
                'token_type' => 'Bearer',
                'user' => $result['user'],
            ], 200);
        } catch (\Exception $e) {
              return response()->json([
                'error' => __('messages.error_otp_verification', ['error' => $e->getMessage()])
            ], 500);
        }
    }

    public function login(LoginRequest $request)
    {
        try {
            $result = $this->authService->login($request->email, $request->password);

            if (!$result) {
                 return response()->json(['message' => __('messages.invalid_credentials')], 401);
            }

            return response()->json([
                'message' => __('messages.login_successful'),
                'access_token' => $result['token'],
                'token_type' => 'Bearer',
                'user' => $result['user'],
            ]);
        } catch (\Exception $e) {
                return response()->json([
                'error' => __('messages.error_login', ['error' => $e->getMessage()])
            ], 500);
        }
    }

    public function resendOtp(ResendOtpRequest $request)
    {
        try {
            $result = $this->authService->resendOtp($request->email);

            if ($result === null) {
               return response()->json(['message' => __('messages.user_not_found')], 404);
            }
            if ($result === 'already_verified') {
                 return response()->json(['message' => __('messages.email_already_verified')], 400);
            }

             return response()->json(['message' => __('messages.new_otp_sent')], 200);
        } catch (\Exception $e) {
              return response()->json([
                'error' => __('messages.error_resending_otp', ['error' => $e->getMessage()])
            ], 500);}
    }

    public function requestPasswordReset(RequestPasswordResetRequest $request)
    {
        try {
            $result = $this->authService->requestPasswordReset($request->email);

            if (!$result) {
                 return response()->json(['message' => __('messages.user_not_found')], 404);
            }

            return response()->json(['message' => __('messages.otp_sent_password_reset')], 200);
        } catch (\Exception $e) {
               return response()->json([
                'error' => __('messages.error_password_reset_request', ['error' => $e->getMessage()])
            ], 500);
        }
    }

    public function verifyResetOtp(VerifyResetOtpRequest $request)
    {
        try {
            $user = $this->authService->verifyResetOtp($request->email, $request->otp_code);

            if (!$user) {
                  return response()->json(['message' => __('messages.invalid_otp')], 401);
            }

           return response()->json(['message' => __('messages.otp_verified_password_reset')], 200);
        } catch (\Exception $e) {
             return response()->json([
                'error' => __('messages.error_otp_verification_password_reset', ['error' => $e->getMessage()])
            ], 500);}
    }

    public function resetPassword(ResetPasswordRequest $request)
    {
        try {
            $result = $this->authService->resetPassword($request->email, $request->otp_code, $request->password);

            if (!$result) {
                 return response()->json(['message' => __('messages.invalid_otp')], 401);
            }

            return response()->json([
                 'message' => __('messages.password_reset_successful'),
                'access_token' => $result['token'],
                'token_type' => 'Bearer',
                'user' => $result['user'],
            ], 200);
        } catch (\Exception $e) {
        return response()->json([
                'error' => __('messages.error_password_reset', ['error' => $e->getMessage()])
            ], 500);
        }
    }

    public function logout(Request $request)
    {
        try {
            $this->authService->logout($request->user());
          return response()->json(['message' => __('messages.logged_out_successfully')], 200);
        } catch (\Exception $e) {
           return response()->json([
                'error' => __('messages.error_logout', ['error' => $e->getMessage()])
            ], 500);}
    }
}
