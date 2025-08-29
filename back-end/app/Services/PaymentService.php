<?php

namespace App\Services;

use RuntimeException;
use App\Models\Booking;
use App\Models\Order;
use App\Models\Payment;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;

class PaymentService
{
    public function payForOrder(Order $order): void
    {
        $buyer = Auth::user();
        $amount = $order->cost;
        $provider = $order->service->provider;

        if (!$buyer->wallet || $buyer->wallet->balance < $amount) {
            throw new RuntimeException('Insufficient wallet balance');
        }
       $points=floor($amount*0.10);
        DB::transaction(function () use ($buyer, $provider, $order, $amount,$points) {
            $buyer->wallet->decrement('balance', $amount);
            $buyer->wallet->increment('loyalty_points',$points);
            $provider->wallet()->firstOrCreate([])->increment('balance', $amount);

            Payment::create([
                'user_id' => $buyer->id,
                'order_id' => $order->id,
                'amount' => $amount,
                'payment_status' => 'paid',
            ]);

            $order->update(['payment_status' => 'paid']);
        });
    }

    public function payForBooking(Booking $booking): void
    {
        $user = Auth::user();
        $amount = $booking->bookingTickets->sum(fn($bt) => $bt->ticket->price * $bt->quantity);
        $eventOwner = $booking->bookingTickets->first()->ticket->event->owner;

        if (!$user->wallet || $user->wallet->balance < $amount) {
            throw new RuntimeException('Insufficient wallet balance');
        }
       $points=floor($amount*0.10);
        DB::transaction(function () use ($user, $eventOwner, $booking, $amount,$points) {
            $user->wallet->decrement('balance', $amount);
            $user->wallet->increment('loyalty_points',$points);
            $eventOwner->wallet()->firstOrCreate([])->increment('balance', $amount);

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
        });
    }

    public function refundBooking(Booking $booking): void
    {
        $user = $booking->user;
        $eventOwner = $booking->bookingTickets->first()->ticket->event->owner;
        $amount = $booking->bookingTickets->sum(fn($bt) => $bt->ticket->price * $bt->quantity);
        $points=floor($amount*0.10);
        if (!$eventOwner->wallet || $eventOwner->wallet->balance < $amount) {
            throw new RuntimeException('Event owner has insufficient wallet balance');
        }
        
        DB::transaction(function () use ($user, $eventOwner, $booking, $amount,$points) {
            $eventOwner->wallet->decrement('balance', $amount);
            $user->wallet->increment('balance', $amount);
            $deductPoints = min($points, $user->wallet->loyalty_points);
            $user->wallet->decrement('loyalty_points', $deductPoints);

            $booking->update([
                'payment_status' => 'unpaid',
                'status' => 'cancelled',
            ]);
        });
    }

    public function partialPayForBooking(Booking $booking, float $amount): void
    {
        $user = $booking->user;
        $eventOwner = $booking->bookingTickets->first()->ticket->event->owner;
        $points=floor($amount*0.10);
        if (!$user->wallet || $user->wallet->balance < $amount) {
            throw new RuntimeException('Insufficient wallet balance');
        }

        DB::transaction(function () use ($user, $eventOwner, $booking, $amount,$points) {
            $user->wallet->decrement('balance', $amount);
            $user->wallet->increment('loyalty_points',$points);
            $eventOwner->wallet()->firstOrCreate([])->increment('balance', $amount);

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
        });
    }

    public function partialRefundBooking(Booking $booking, float $amount): void
    {
        $user = $booking->user;
        $eventOwner = $booking->bookingTickets->first()->ticket->event->owner;
        $points=floor($amount*0.10);
        if (!$eventOwner->wallet || $eventOwner->wallet->balance < $amount) {
            throw new RuntimeException('Event owner has insufficient wallet balance');
        }

        DB::transaction(function () use ($user, $eventOwner, $booking, $amount,$points) {
            $eventOwner->wallet->decrement('balance', $amount);
            $user->wallet->increment('balance', $amount);
            $deductPoints = min($points, $user->wallet->loyalty_points);
            $user->wallet->decrement('loyalty_points', $deductPoints);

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
        });
    }
}
