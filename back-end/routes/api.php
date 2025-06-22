<?php

use App\Http\Controllers\AccountController;
use App\Http\Controllers\AdController;
use App\Http\Controllers\AuthController;
use App\Http\Controllers\CategoryController;
use App\Http\Controllers\ProductController;
use App\Http\Controllers\ServiceController;
use App\Http\Controllers\UserController;
use App\Http\Controllers\WalletController;
use App\Models\Wallet;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use PHPUnit\Architecture\Services\ServiceContainer;

// Public Routes
Route::post('/register', [AuthController::class, 'register']);
Route::post('/verify-otp', [AuthController::class, 'verifyOtp']);
Route::post('/login', [AuthController::class, 'login']);
Route::post('/resend-otp', [AuthController::class, 'resendOtp']);
Route::post('/request-password-reset', [AuthController::class, 'requestPasswordReset']);
Route::post('/verify-reset-otp', [AuthController::class, 'verifyResetOtp']);
Route::post('/reset-password', [AuthController::class, 'resetPassword']);



Route::middleware('auth:sanctum')->group(function () {
    // Routes For Users
    Route::middleware('role:user')->group(function () {
        Route::post('/logout', [AuthController::class, 'logout']);
        // show user profile
        Route::get('/users/show', [UserController::class, 'showProfile']);
        // update user profile
        Route::post('/users/update', [UserController::class, 'updateProfile']);
        // delete user profile
        Route::delete('/users/delete', [UserController::class, 'deleteAccount']);
        // send account promotion order
        Route::post('/account/promotion', [AccountController::class, 'sendAccountPromotionOrder']);

        // CRUD ads
        Route::get('/ads',  [AdController::class, 'index']);
        Route::post('/ads/create', [AdController::class, 'store']);
        Route::get('/ads/{ad}',  [AdController::class, 'show']);
        Route::post('/ads/update/{ad}', [AdController::class, 'update']);
        Route::delete('/ads/delete/{ad}', [AdController::class, 'destroy']);


        Route::apiResource('services', ServiceController::class)->except(['update'])
            ->middleware('can:services-add');

        Route::post('services/{id}', [ServiceController::class, 'update'])->name('services.update');

        Route::apiResource('services.products', ProductController::class)->except(['update']);

        Route::post('services/{service}/products/{product}', [ProductController::class, 'update'])
            ->name('products.update');
        Route::get('/myservices', [ServiceController::class, 'showProviderServices']);
    });



    // Routes For Admins
    Route::middleware('role:admin')->group(function () {
        // get all users
        Route::get('/users', [UserController::class, 'index']);
        // accept promotion order
        Route::post('/account/promotion-accept/{order}', [AccountController::class, 'acceptAccountPromotionOrder']);
        // reject promotion order
        Route::post('/account/promotion-reject/{order}', [AccountController::class, 'rejectAccountPromotionOrder']);
        // get all account promotion orders
        Route::get('/account/promotions', [AccountController::class, 'getAccountPromotionOrders']);
        Route::apiResource('categories', CategoryController::class)->except(['update']);
        Route::post('categories/{id}', [CategoryController::class, 'update'])->name('categories.update');
    });


    // get wallet data
    Route::get('/getwallet', [WalletController::class, 'showwallet']);
});
