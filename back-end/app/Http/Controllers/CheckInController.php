<?php

namespace App\Http\Controllers;

use App\Services\CheckInService;
use Illuminate\Support\Facades\Auth;
use Illuminate\Http\Request;

class CheckInController extends Controller
{
    protected $checkinService;

    public function __construct(CheckInService $checkinService)
    {
        $this->checkinService = $checkinService;
    }

    public function checkIn(Request $request)
    {
        $request->validate([
    'token' => 'required|string',
    'event_id' => 'required|integer|exists:events,id',
]);

        $ownerId = Auth::id();

        try {
            $checkin = $this->checkinService->checkInByToken($request->token, $ownerId,$request->event_id);

            return response()->json([
                'message' => __('messages.checkin_success'),
                'data' => $checkin,
            ], 200);
        } catch (\Exception $e) {
            return response()->json([
                 'message' => __('messages.checkin_failed'),
                'error' => $e->getMessage(),
            ], 400);
        }
    }
       public function index($eventId)
    {
        try {
            $ownerId = Auth::id();
            $checkins = $this->checkinService->listCheckInUsers($eventId, $ownerId);

            return response()->json([
                'status' => 'success',
                'message' => __('messages.checkin_list_success'),
                'data' => $checkins,
            ]);
        } catch (\Exception $e) {
            return response()->json([
                'status' => 'error',
                'message' => __('messages.checkin_list_failed'),
                'error' => $e->getMessage(),
            ], 500);
        }
    }
}
