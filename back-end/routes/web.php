<?php

use App\Http\Controllers\WebInvitationController;
use Illuminate\Support\Facades\Route;

Route::get('/', function () {
    return view('welcome');
    
});



Route::get('/invitation/respond/{token}', [WebInvitationController::class, 'showResponseForm']);
Route::post('/invitation/respond/{token}', [WebInvitationController::class, 'handleResponse']);

