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

        DB::transaction(function () use ($buyer, $provider, $order, $amount) {
            $buyer->wallet->decrement('balance', $amount);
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

        DB::transaction(function () use ($user, $eventOwner, $booking, $amount) {
            $user->wallet->decrement('balance', $amount);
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

        if (!$eventOwner->wallet || $eventOwner->wallet->balance < $amount) {
            throw new RuntimeException('Event owner has insufficient wallet balance');
        }

        DB::transaction(function () use ($user, $eventOwner, $booking, $amount) {
            $eventOwner->wallet->decrement('balance', $amount);
            $user->wallet->increment('balance', $amount);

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

        if (!$user->wallet || $user->wallet->balance < $amount) {
            throw new RuntimeException('Insufficient wallet balance');
        }

        DB::transaction(function () use ($user, $eventOwner, $booking, $amount) {
            $user->wallet->decrement('balance', $amount);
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

        if (!$eventOwner->wallet || $eventOwner->wallet->balance < $amount) {
            throw new RuntimeException('Event owner has insufficient wallet balance');
        }

        DB::transaction(function () use ($user, $eventOwner, $booking, $amount) {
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
        });
    }
}
