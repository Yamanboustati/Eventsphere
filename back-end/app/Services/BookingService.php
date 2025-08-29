<?php

namespace App\Services;

use Exception;
use App\Models\Booking;
use App\Models\BookingTicket;
use App\Models\Ticket;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Illuminate\Http\Request;
use App\Http\Controllers\PaymentController;

class BookingService
{
    public function createBooking(array $data)
    {
        return DB::transaction(function () use ($data) {
            $user = Auth::user();
            $totalCost = 0;

            foreach ($data['tickets'] as $item) {
                $ticket = Ticket::findOrFail($item['ticket_id']);
                $totalCost += $ticket->price * $item['quantity'];
            }

            $booking = Booking::create([
                'user_id' => $user->id,
                'event_id' => $data['event_id'],
                'cost' => $totalCost,
                'payment_status' => 'unpaid',
                'status' => 'pending',
                'registration_code' => strtoupper(uniqid('BK')),
            ]);

            foreach ($data['tickets'] as $item) {
                BookingTicket::create([
                    'booking_id' => $booking->id,
                    'ticket_id' => $item['ticket_id'],
                    'quantity' => $item['quantity'],
                ]);
            }

            $paymentController = app(PaymentController::class);
            $payRequest = new Request(['booking_id' => $booking->id]);
            $payResponse = $paymentController->payForBooking($payRequest);

            if ($payResponse->getStatusCode() !== 200) {
                throw new Exception("Payment failed");
            }

            return $booking->refresh()->load('bookingTickets');
        });
    }

    public function updateBooking($id, array $data)
    {
        return DB::transaction(function () use ($id, $data) {
            $booking = Booking::with(['bookingTickets.ticket.event.owner.wallet', 'user.wallet'])->findOrFail($id);
            $oldCost = $booking->cost;
            $totalCost = 0;

            $existingTickets = $booking->bookingTickets->keyBy('ticket_id');

            foreach ($data['tickets'] as $item) {
                $ticket = Ticket::findOrFail($item['ticket_id']);
                $quantity = $item['quantity'];

                if ($quantity === 0) {
                    if ($existingTickets->has($item['ticket_id'])) {
                        $existingTickets[$item['ticket_id']]->delete();
                    }
                    continue;
                }

                $totalCost += $ticket->price * $quantity;

                if ($existingTickets->has($item['ticket_id'])) {
                    $existingTickets[$item['ticket_id']]->update(['quantity' => $quantity]);
                } else {
                    BookingTicket::create([
                        'booking_id' => $booking->id,
                        'ticket_id' => $item['ticket_id'],
                        'quantity' => $quantity,
                    ]);
                }
            }

            $booking->update([
                'cost' => $totalCost,
                'payment_status' => 'unpaid',
                'status' => 'pending',
            ]);

            $paymentController = app(PaymentController::class);

            if ($totalCost > $oldCost) {
                $diff = $totalCost - $oldCost;
                $partialPayResponse = $paymentController->partialPayForBooking($booking, $diff);
                if ($partialPayResponse->getStatusCode() !== 200) {
                    throw new Exception("Partial payment failed");
                }
            } elseif ($totalCost < $oldCost) {
                $diff = $oldCost - $totalCost;
                $partialRefundResponse = $paymentController->partialRefundBooking($booking, $diff);
                if ($partialRefundResponse->getStatusCode() !== 200) {
                    throw new Exception("Partial refund failed");
                }
            }

            return $booking->refresh()->load('bookingTickets');
        });
    }

    public function deleteBooking($id)
    {
        return DB::transaction(function () use ($id) {
            $booking = Booking::with('bookingTickets')->findOrFail($id);

            $paymentController = app(PaymentController::class);
            $refundResponse = $paymentController->refundBooking(new Request(['booking_id' => $booking->id]));

            if ($refundResponse->getStatusCode() !== 200) {
                throw new Exception("Refund failed");
            }

            $booking->bookingTickets()->delete();
            $booking->delete();
        });
    }
}
