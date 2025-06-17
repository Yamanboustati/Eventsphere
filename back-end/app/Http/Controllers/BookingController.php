<?php
namespace App\Http\Controllers;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use App\Models\Booking;
use App\Models\BookingTicket;
use App\Models\Ticket;
use App\Http\Controllers\PaymentController;
use App\Http\Requests\StoreBookingRequest;
use App\Http\Requests\UpdateBookingRequest;

class BookingController extends Controller
{
    public function store(StoreBookingRequest $request)
    {
        $data = $request->validated();
        $user = Auth::user();

        DB::beginTransaction();

        try {
          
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

            DB::commit();
      
            $paymentController = app(PaymentController::class);
            $payRequest = new Request(['booking_id' => $booking->id]);
            $payResponse = $paymentController->payForBooking($payRequest);

            if ($payResponse->getStatusCode() !== 200) {
                return $payResponse;
            }
          $booking->refresh();

            return response()->json([
                'message' => 'Booking created and payment successful',
                'booking' => $booking->load('bookingTickets'),
            ], 201);

        } catch (\Exception $e) {
            DB::rollBack();
            return response()->json(['error' => 'Booking creation failed', 'details' => $e->getMessage()], 500);
        }
    }

public function update(UpdateBookingRequest $request, $id)
{
    $data = $request->validated();
    $booking = Booking::with(['bookingTickets.ticket.event.owner.wallet', 'user.wallet'])->findOrFail($id);
    $oldCost = $booking->cost ?? 0;

    DB::beginTransaction();

    try {
        $totalCost = 0;
        $existingTickets = $booking->bookingTickets->keyBy('ticket_id');

        foreach ($data['tickets'] as $item) {
            $ticketId = $item['ticket_id'];
            $quantity = $item['quantity'];
            $ticket = Ticket::findOrFail($ticketId);

            if ($quantity === 0) {
                if ($existingTickets->has($ticketId)) {
                    $existingTickets[$ticketId]->delete();
                }
                continue;
            }

            $totalCost += $ticket->price * $quantity;

            if ($existingTickets->has($ticketId)) {
                $existingTickets[$ticketId]->update(['quantity' => $quantity]);
            } else {
                BookingTicket::create([
                    'booking_id' => $booking->id,
                    'ticket_id' => $ticketId,
                    'quantity' => $quantity,
                ]);
            }
        }

       
        $booking->update([
            'cost' => $totalCost,
            'payment_status' => 'unpaid',
            'status' => 'pending',
        ]);

        DB::commit();

        $paymentController = app(PaymentController::class);

        if ($totalCost > $oldCost) {
            $diff = $totalCost - $oldCost;
            $partialPayResponse = $paymentController->partialPayForBooking($booking, $diff);

            if ($partialPayResponse->getStatusCode() !== 200) {
                return $partialPayResponse;
            }

        } elseif ($totalCost < $oldCost) {
            $diff = $oldCost - $totalCost;
            $partialRefundResponse = $paymentController->partialRefundBooking($booking, $diff);

            if ($partialRefundResponse->getStatusCode() !== 200) {
                return $partialRefundResponse;
            }
        }
         $booking->refresh();
        return response()->json([
            'message' => 'Booking updated and payment adjusted successfully',
            'booking' => $booking->load('bookingTickets'),
        ]);

    } catch (\Exception $e) {
        DB::rollBack();
        return response()->json([
            'error' => 'Booking update failed',
            'details' => $e->getMessage()
        ], 500);
    }
}

    public function destroy($id)
    {
        $booking = Booking::with('bookingTickets')->findOrFail($id);

        DB::beginTransaction();

        try {
           
            $paymentController = app(PaymentController::class);
            $refundRequest = new Request(['booking_id' => $booking->id]);
            $refundResponse = $paymentController->refundBooking($refundRequest);

            if ($refundResponse->getStatusCode() !== 200) {
                return $refundResponse;
            }

            $booking->bookingTickets()->delete();
            $booking->delete();

            DB::commit();

            return response()->json(['message' => 'Booking refunded and deleted successfully']);

        } catch (\Exception $e) {
            DB::rollBack();
            return response()->json(['error' => 'Refund or deletion failed', 'details' => $e->getMessage()], 500);
        }
    }
}
