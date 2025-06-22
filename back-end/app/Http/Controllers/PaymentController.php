<?php

namespace App\Http\Controllers;

use App\Http\Requests\PayWithWalletRequest;
use App\Models\Booking;
use App\Models\Order;
use App\Models\Payment;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;

class PaymentController extends Controller
{
    public function payForOrder(Request $request)
{
    $data = $request->validate([
        'order_id' => 'required|exists:orders,id',
    ]);
    $buyer = Auth::user();

    $order = Order::with('service.provider.wallet')->findOrFail($data['order_id']);
    $amount = $order->cost;

    if (!$buyer->wallet || $buyer->wallet->balance < $amount) {
        return response()->json(['error' => 'Insufficient wallet balance'], 400);
    }

    $provider = $order->service->provider;

    DB::beginTransaction();

    try {
        $buyer->wallet->decrement('balance', $amount);

        if (!$provider->wallet) {
            $provider->wallet()->create(['balance' => 0]);
            $provider->refresh();
        }

        $provider->wallet->increment('balance', $amount);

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

        return response()->json(['message' => 'Payment successful']);
    } catch (\Exception $e) {
        DB::rollBack();
        return response()->json(['error' => 'Payment failed', 'details' => $e->getMessage()], 500);
    }

    

    }
     public function payForBooking(Request $request){
        $data=$request->validate([
            'booking_id'=>'required|exists:bookings,id',
        ]);
        $user=Auth::user();
       $booking = Booking::with('bookingTickets.ticket.event.owner.wallet')->findOrFail($data['booking_id']);

    $amount = $booking->bookingTickets->sum(function ($bookingTicket) {
        return $bookingTicket->ticket->price * $bookingTicket->quantity;
    });

    $eventOwner = $booking->bookingTickets->first()->ticket->event->owner;

          if (!$user->wallet || $user->wallet->balance < $amount) {
            return response()->json(['error' => 'Insufficient wallet balance'], 400);
        }

       DB::beginTransaction();
       try{
        $user->wallet->decrement('balance',$amount);
         if (!$eventOwner->wallet) {
                $eventOwner->wallet()->create(['balance' => 0]);
                $eventOwner->refresh();
            }
            $eventOwner->wallet->increment('balance',$amount);
              Payment::create([
                'user_id' => $user->id,
                'booking_id' => $booking->id,
                'amount' => $amount,
                'payment_status' => 'paid',
            ]);
           $booking->update([
    'payment_status' => 'paid',
    'status' => 'confirmed' 
]);
            DB::commit();
            return response()->json(['message' => 'Booking payment successful']);
       }catch (\Exception $e) {
            DB::rollBack();
            return response()->json(['error' => 'Payment failed', 'details' => $e->getMessage()], 500);
        }
    }



     public function refundBooking(Request $request){
        $data=$request->validate(['booking_id'=>'required|exists:bookings,id']);
        
         $booking = Booking::with('bookingTickets.ticket.event.owner.wallet')->findOrFail($data['booking_id']);

    $user = $booking->user;
    $eventOwner = $booking->bookingTickets->first()->ticket->event->owner;

    $amount = $booking->bookingTickets->sum(function ($bookingTicket) {
        return $bookingTicket->ticket->price * $bookingTicket->quantity;
    }); 
            if (!$eventOwner->wallet || $eventOwner->wallet->balance < $amount) {
            return response()->json(['error' => 'Event owner has insufficient wallet balance'], 400);
        }
        DB::beginTransaction();
        try{
            $eventOwner->wallet->decrement('balance',$amount);
            $user->wallet->increment('balance',$amount);
                $booking->update(['payment_status' => 'unpaid', 'status' => 'cancelled']);

            DB::commit();

            return response()->json(['message' => 'Booking refunded successfully']);
        } catch (\Exception $e) {
            DB::rollBack();
            return response()->json(['error' => 'Refund failed', 'details' => $e->getMessage()], 500);
        }
        }
     

        public function partialPayForBooking($booking, $amount)
{
    $user = $booking->user;
    $eventOwner = $booking->bookingTickets->first()->ticket->event->owner;

    if (!$user->wallet || $user->wallet->balance < $amount) {
        return response()->json(['error' => 'Insufficient wallet balance'], 400);
    }

    DB::beginTransaction();
    try {
        $user->wallet->decrement('balance', $amount);

        

        $eventOwner->wallet->increment('balance', $amount);

        Payment::create([
            'user_id' => $user->id,
            'booking_id' => $booking->id,
            'amount' => $amount,
            'payment_status' => 'paid',
        ]);
              $booking->update([
    'payment_status' => 'paid',
    'status' => 'confirmed',
]);
        DB::commit();
     

        return response()->json(['message' => 'Partial payment successful'], 200);
    } catch (\Exception $e) {
        DB::rollBack();
        return response()->json(['error' => 'Partial payment failed', 'details' => $e->getMessage()], 500);
    }
}



public function partialRefundBooking($booking, $amount)
{
    $user = $booking->user;
    $eventOwner = $booking->bookingTickets->first()->ticket->event->owner;

    if (!$eventOwner->wallet || $eventOwner->wallet->balance < $amount) {
        return response()->json(['error' => 'Event owner has insufficient wallet balance'], 400);
    }

    DB::beginTransaction();
    try {
        $eventOwner->wallet->decrement('balance', $amount);
        $user->wallet->increment('balance', $amount);

        Payment::create([
            'user_id' => $user->id,
            'booking_id' => $booking->id,
            'amount' => -$amount,
            'payment_status' => 'paid',
        ]);
               $booking->update([
    'payment_status' => 'paid',
    'status' => 'confirmed',
]);
        DB::commit();
 

        return response()->json(['message' => 'Partial refund successful'], 200);
    } catch (\Exception $e) {
        DB::rollBack();
        return response()->json(['error' => 'Partial refund failed', 'details' => $e->getMessage()], 500);
    }
}

    }
