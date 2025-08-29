<?php

namespace App\Http\Controllers;

use RuntimeException;
use Exception;
use App\Models\Booking;
use App\Models\Order;
use Illuminate\Http\Request;
use App\Services\PaymentService;
use Illuminate\Support\Facades\Auth;

class PaymentController extends Controller
{
    protected $paymentService;

    public function __construct(PaymentService $paymentService)
    {
        $this->paymentService = $paymentService;
    }

    public function payForOrder(Request $request)
    {
        $data = $request->validate(['order_id' => 'required|exists:orders,id']);
        $order = Order::with('service.provider.wallet')->findOrFail($data['order_id']);

        try {
            $this->paymentService->payForOrder($order);
            return response()->json(['message' => 'Payment successful']);
        } catch (RuntimeException $e) {
            return response()->json(['error' => $e->getMessage()], 400);
        } catch (Exception $e) {
            return response()->json(['error' => 'Payment failed', 'details' => $e->getMessage()], 500);
        }
    }

    public function payForBooking(Request $request)
    {
        $data = $request->validate(['booking_id' => 'required|exists:bookings,id']);
        $booking = Booking::with('bookingTickets.ticket.event.owner.wallet')->findOrFail($data['booking_id']);

        try {
            $this->paymentService->payForBooking($booking);
            return response()->json(['message' => 'Booking payment successful']);
        } catch (RuntimeException $e) {
            return response()->json(['error' => $e->getMessage()], 400);
        } catch (Exception $e) {
            return response()->json(['error' => 'Payment failed', 'details' => $e->getMessage()], 500);
        }
    }

    public function refundBooking(Request $request)
    {
        $data = $request->validate(['booking_id' => 'required|exists:bookings,id']);
        $booking = Booking::with('bookingTickets.ticket.event.owner.wallet')->findOrFail($data['booking_id']);

        try {
            $this->paymentService->refundBooking($booking);
            return response()->json(['message' => 'Booking refunded successfully']);
        } catch (RuntimeException $e) {
            return response()->json(['error' => $e->getMessage()], 400);
        } catch (Exception $e) {
            return response()->json(['error' => 'Refund failed', 'details' => $e->getMessage()], 500);
        }
    }

    public function partialPayForBooking(Booking $booking, float $amount)
    {
        try {
            $this->paymentService->partialPayForBooking($booking, $amount);
            return response()->json(['message' => 'Partial payment successful']);
        } catch (RuntimeException $e) {
            return response()->json(['error' => $e->getMessage()], 400);
        } catch (Exception $e) {
            return response()->json(['error' => 'Partial payment failed', 'details' => $e->getMessage()], 500);
        }
    }

    public function partialRefundBooking(Booking $booking, float $amount)
    {
        try {
            $this->paymentService->partialRefundBooking($booking, $amount);
            return response()->json(['message' => 'Partial refund successful']);
        } catch (RuntimeException $e) {
            return response()->json(['error' => $e->getMessage()], 400);
        } catch (Exception $e) {
            return response()->json(['error' => 'Partial refund failed', 'details' => $e->getMessage()], 500);
        }
    }
}
