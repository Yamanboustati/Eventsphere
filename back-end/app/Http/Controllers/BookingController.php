<?php

namespace App\Http\Controllers;

use Exception;
use App\Http\Requests\StoreBookingRequest;
use App\Http\Requests\UpdateBookingRequest;
use App\Models\Notification;
use App\Services\BookingService;
use App\Services\FcmService;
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

        $lang = $request->header('Accept-Language') ?? 'en';

        
        $title_en = 'Booking Confirmed!';
        $message_en = 'Your tickets have been booked successfully.';
        $title_ar = 'تم حجز التذاكر!';
        $message_ar = 'تم حجز تذاكرك بنجاح.';

       
        $notification = Notification::create([
            'user_id' => $request->user()->id,
            'title_en' => $title_en,
            'title_ar' => $title_ar,
            'message_en' => $message_en,
            'message_ar' => $message_ar,
            'seen' => false,
        ]);

        
        if ($request->user()->device) {
            $fcm = new FcmService();
            $fcm->sendToToken(
                $request->user()->device->token,
                $lang === 'ar' ? $title_ar : $title_en,
                $lang === 'ar' ? $message_ar : $message_en
            );
        }

        return response()->json([
            'message' => __('messages.booking_created_successfully'),
            'booking' => $booking,
            'qr_code_url' => ('storage/qrcodes/' . $booking->qr_code),
        ], 201);

    } catch (\Exception $e) {
        return response()->json([
            'error' => __('messages.booking_creation_failed'),
            'details' => $e->getMessage()
        ], 500);
    }
}


    public function update(UpdateBookingRequest $request, $id): JsonResponse
    {
        try {
            $booking = $this->bookingService->updateBooking($id, $request->validated());

            return response()->json([
                 'message' => __('messages.booking_updated_successfully'),
                'booking' => $booking,
            ]);
        } catch (Exception $e) {
            return response()->json([
                'error' => __('messages.booking_update_failed'),
                'details' => $e->getMessage()
            ], 500);
        }
    }

    public function destroy($id): JsonResponse
    {
        try {
            $this->bookingService->deleteBooking($id);

            return response()->json([  'message' => __('messages.booking_deleted_successfully')]);
        } catch (\Exception $e) {
            return response()->json([
                'error' => __('messages.booking_deletion_failed'),
                'details' => $e->getMessage()
            ], 500);
        }
    }
    public function OwnerIndex()
    {
        try{
            $bookings=$this->bookingService->getBookingForOwner();
             return response()->json([
                  'message' => __('messages.owner_bookings_retrieved'),
                'bookings' => $bookings]);
        }catch (\Exception $e) {
        return response()->json([
               'error' => __('messages.error_retrieving_owner_bookings'),
            'details' => $e->getMessage()
        ], 500);
    }

    }
    public function userIndex(){
        try{
            $bookings=$this->bookingService->getBookingForUser();
            return response()->json([
                  'message' => __('messages.user_bookings_retrieved'),
                'bookings'=>$bookings]);
        }catch (\Exception $e) {
        return response()->json([
           'error' => __('messages.error_retrieving_user_bookings'),
            'details' => $e->getMessage()
        ], 500);
    }

    }
    public function show ($id){
       try{ $booking=$this->bookingService->getBookingById($id);
        return response()->json([
             'message' => __('messages.booking_retrieved_successfully'),
            'booking'=>$booking]);
    } catch (\Exception $e) {
        return response()->json([
             'error' => __('messages.error_retrieving_booking'),
            'details' => $e->getMessage()
        ], 404);
    }
    }
}
