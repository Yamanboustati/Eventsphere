<?php

namespace App\Http\Controllers;

use Exception;
use App\Http\Requests\StoreBookingRequest;
use App\Http\Requests\UpdateBookingRequest;
use App\Services\BookingService;
use Illuminate\Http\JsonResponse;

class BookingController extends Controller
{
    protected $bookingService;

    public function __construct(BookingService $bookingService)
    {
        $this->bookingService = $bookingService;
    }

    public function store(StoreBookingRequest $request): JsonResponse
    {
        try {
            $booking = $this->bookingService->createBooking($request->validated());

            return response()->json([
                'message' => 'Booking created and payment successful',
                'booking' => $booking,
            ], 201);
        } catch (Exception $e) {
            return response()->json([
                'error' => 'Booking creation failed',
                'details' => $e->getMessage()
            ], 500);
        }
    }

    public function update(UpdateBookingRequest $request, $id): JsonResponse
    {
        try {
            $booking = $this->bookingService->updateBooking($id, $request->validated());

            return response()->json([
                'message' => 'Booking updated and payment adjusted successfully',
                'booking' => $booking,
            ]);
        } catch (Exception $e) {
            return response()->json([
                'error' => 'Booking update failed',
                'details' => $e->getMessage()
            ], 500);
        }
    }

    public function destroy($id): JsonResponse
    {
        try {
            $this->bookingService->deleteBooking($id);

            return response()->json(['message' => 'Booking refunded and deleted successfully']);
        } catch (Exception $e) {
            return response()->json([
                'error' => 'Refund or deletion failed',
                'details' => $e->getMessage()
            ], 500);
        }
    }
}
