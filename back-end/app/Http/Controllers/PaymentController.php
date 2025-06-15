<?php

namespace App\Http\Controllers;

use App\Http\Requests\PayWithWalletRequest;
use App\Models\Order;
use App\Models\Payment;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;

class PaymentController extends Controller
{
    public function pay(Request $request ){
        $data=$request->validate(['user_id' => 'required|exists:users,id',
            'order_id' => 'required|exists:orders,id',
        ]);
        $buyer= User::with('wallet')->findOrFail($data['user_id']);
        $order=Order::with('service.provider.wallet')->findOrFail($data['order_id']);
        $amount=$order->cost;
         if (!$buyer->wallet || $buyer->wallet->balance < $amount) {
        return response()->json(['error' => 'Insufficient wallet balance'], 400);
    }
    $provider = $order->service->provider;


    DB::beginTransaction();
    try{
    $buyer->wallet->decrement('balance',$amount);
    if(!$provider->wallet){
        $provider->wallet()->create(['balance'=>0]);
        $provider->refresh();

    }
    $provider->wallet->increment('balance',$amount);
    Payment::create([
        'user_id' => $buyer->id,
        'order_id' => $order->id,
        'amount' => $amount,
        'payment_status' => 'paid',
    ]);
       $order->update([
        'payment_status' => 'paid',
    ]);

    DB::commit();

    return response()->json(['message' => 'Payment successful']);}catch(\Exception $e) {
        DB::rollBack();
        return response()->json(['error' => 'Payment failed', 'details' => $e->getMessage()], 500);
    }
    

    }
}
