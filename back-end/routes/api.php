<?php

use App\Http\Controllers\AccountController;
use App\Http\Controllers\AccountPromotionOrder;
use App\Http\Controllers\AdController;
use App\Http\Controllers\AuthController;
use App\Http\Controllers\BookingController;
use App\Http\Controllers\CategoryController;
use App\Http\Controllers\CheckInController;
use App\Http\Controllers\EventController;
use App\Http\Controllers\FavoriteController;
use App\Http\Controllers\FriendshipController;
use App\Http\Controllers\InvitationController;
use App\Http\Controllers\OrderController;
use App\Http\Controllers\ProductController;
use App\Http\Controllers\ReviewController;
use App\Http\Controllers\ServiceController;
use App\Http\Controllers\TicketController;
use App\Http\Controllers\UserController;
use App\Http\Controllers\WalletController;
use App\Http\Middleware\Localization;
use App\Models\CheckIn;
use App\Models\Event;
use App\Models\Wallet;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use Pest\Bootstrappers\BootKernelDump;
use PHPUnit\Architecture\Services\ServiceContainer;
use App\Http\Controllers\DeviceController;
use App\Http\Controllers\NotificationController;
use App\Services\FcmService;


Route::middleware(Localization::class)->group(function () {
Route::post('/register', [AuthController::class, 'register']);
Route::post('/verify-otp', [AuthController::class, 'verifyOtp']);
Route::post('/login', [AuthController::class, 'login']);
Route::post('/resend-otp', [AuthController::class, 'resendOtp']);
Route::post('/request-password-reset', [AuthController::class, 'requestPasswordReset']);
Route::post('/verify-reset-otp', [AuthController::class, 'verifyResetOtp']);
Route::post('/reset-password', [AuthController::class, 'resetPassword']);
});
Route::middleware(['auth:sanctum', Localization::class])->group(function () {

Route::post('devices/register', [DeviceController::class, 'register']);
Route::post('devices/unregister', [DeviceController::class, 'unregister']);
    // Routes For Users
    Route::middleware('role:user')->group(function () {
        Route::post('/logout', [AuthController::class, 'logout']);

        // User profile routes
        Route::get('/users/show', [UserController::class, 'showProfile']);
        Route::post('/users/update', [UserController::class, 'updateProfile']);
        Route::delete('/users/delete', [UserController::class, 'deleteAccount']);

        // Account promotion
        Route::post('/account/promotion', [AccountController::class, 'sendAccountPromotionOrder']);

        

    
        Route::get('events/search', [EventController::class, 'searchEvent']);
        Route::get('events/filter', [EventController::class, 'filter']);
        Route::get('events/category/{categoryId}', [EventController::class, 'indexByCategory']);
        Route::get('/events/owner', [EventController::class, 'listOwnerEvents']);
        Route::get('/events/{id}/analytics', [EventController::class, 'analytics']);

        Route::apiResource('events', EventController::class)->except(['update']);
        Route::post('events/{id}', [EventController::class, 'update'])->name('events.update');

        // Tickets related to events
        Route::get('events/{eventId}/tickets', [TicketController::class, 'indexForUser']);
        Route::get('events/{eventId}/tickets/owner', [TicketController::class, 'indexForOwner']);
        Route::post('events/{eventId}/tickets', [TicketController::class, 'store']);

        // Tickets routes
        Route::post('tickets/{id}', [TicketController::class, 'update']);
        Route::get('tickets/{id}', [TicketController::class, 'show']);
        Route::delete('tickets/{id}', [TicketController::class, 'destroy']);


        //ads 
        Route::get('/ads',  [AdController::class, 'index']);
        Route::post('/ads/create', [AdController::class, 'store']);
        Route::get('/ads/{ad}',  [AdController::class, 'show']);
        Route::post('/ads/update/{ad}', [AdController::class, 'update']);
        Route::delete('/ads/delete/{ad}', [AdController::class, 'destroy']);

        // --- Services & products ---
         Route::get('/services/search', [ServiceController::class, 'searchService']);
        Route::apiResource('services', ServiceController::class)->except(['update']);
        Route::post('services/{id}', [ServiceController::class, 'update'])->name('services.update');
        Route::apiResource('services.products', ProductController::class)->except(['update']);
        Route::post('services/{service}/products/{product}', [ProductController::class, 'update'])->name('products.update');
        Route::get('/myservices', [ServiceController::class, 'showProviderServices']);
        Route::get('/services/category/{categoryId}', [ServiceController::class, 'indexByCategory']);
       
        // --- Orders ---
        Route::post('/orders', [OrderController::class, 'store']);
        Route::post('/orders/{id}', [OrderController::class, 'update']);
        Route::delete('/orders/{id}', [OrderController::class, 'destroy']);
        Route::post('/orders/{id}/accept', [OrderController::class, 'acceptOrder']);
        Route::post('/orders/{id}/reject', [OrderController::class, 'rejectOrder']);
        Route::get('/orders/provider', [OrderController::class, 'indexProviderOrder']);
        Route::get('/orders/owner', [OrderController::class, 'indexOwnerOrder']);

        // --- Bookings ---
        Route::post('/bookings', [BookingController::class, 'store']);
        Route::post('/bookings/{id}', [BookingController::class, 'update']);
        Route::delete('/bookings/{id}', [BookingController::class, 'destroy']);
        Route::get('/bookings/owner', [BookingController::class, 'ownerIndex']);
        Route::get('/bookings/user', [BookingController::class, 'userIndex']);
        Route::get('/booking/{id}', [BookingController::class, 'show']);

        // --- Categories ---
        Route::get('categories/services', [CategoryController::class, 'indexServicesCategorties']);
        Route::get('categories/events', [CategoryController::class, 'indexEventsCategorties']);

        // --- Friendship ---
        Route::get('/friends', [FriendshipController::class, 'index']);
        Route::post('/friend-request', [FriendshipController::class, 'sendRequest']);
        Route::post('friend-request/accept/{fromuserid}', [FriendshipController::class, 'acceptRequest']);
        Route::post('friend-request/reject/{fromuserid}', [FriendshipController::class, 'rejectRequest']);
        Route::get('/search-user', [FriendshipController::class, 'searchUser']);
        Route::get('/friend-requests/pending', [FriendshipController::class, 'listPendingRequests']);

        // --- Invitations ---
        Route::post('/invitations/send', [InvitationController::class, 'send']);
        Route::post('/invitations/{invitation}/accept', [InvitationController::class, 'accept']);
        Route::post('/invitations/{invitation}/reject', [InvitationController::class, 'reject']);
        Route::post('/invitations/{invitation}', [InvitationController::class, 'update']);
        Route::delete('/invitations/{invitation}', [InvitationController::class, 'destroy']);
        Route::get('/invitations/sent', [InvitationController::class, 'indexEventInvitations']);
        Route::get('/invitations/received', [InvitationController::class, 'indexMyInvitations']);
        Route::get('/invitations/{invitation}', [InvitationController::class, 'show']);

        // --- Check-ins ---
        Route::post('/check-in', [CheckInController::class, 'checkIn']);
        Route::get('/check-ins/{eventid}', [CheckInController::class, 'index']);


        //favorite
          Route::get('/favorites', [FavoriteController::class, 'index']);
          Route::post('/favorites/add', [FavoriteController::class, 'add']);
          Route::delete('/favorites/remove', [FavoriteController::class, 'remove']);
          


          //review(Rate&Comment)
         Route::post('/review', [ReviewController::class, 'store']);//use to create or edit rating or comment
         Route::delete('/review/delete', [ReviewController::class, 'delete']);//use to rating or comment
         Route::get('/reviews/comments', [ReviewController::class, 'index']);
          Route::post('/review/reply', [ReviewController::class, 'reply']);
          Route::get('/reviews/{reviewId}/replies', [ReviewController::class, 'replies']);
          Route::post('/replies/{replyId}', [ReviewController::class, 'editReply']);
         Route::delete('/replies/{replyId}', [ReviewController::class, 'deleteReply']);

         //notification 
             Route::get('/notifications', [NotificationController::class, 'index']);


            
    });


    // Routes For Admins
    Route::middleware('role:admin')->group(function () {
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

    // Public Routes
    Route::get('/getwallet', [WalletController::class, 'showWallet']);
    Route::post('/pointsconvert',[WalletController::class,'convertPoints']);
});
