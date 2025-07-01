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
        ]);

        $ownerId = Auth::id();

        try {
            $checkin = $this->checkinService->checkInByToken($request->token, $ownerId);

            return response()->json([
                'message' => 'Check-in successful',
                'data' => $checkin,
            ], 200);
        } catch (\Exception $e) {
            return response()->json([
                'message' => 'Check-in failed',
                'error' => $e->getMessage(),
            ], 400);
        }
    }
    public function index($eventId){
        $ownerId=Auth::id();
        $checkins=$this->checkinService->listCheckInUsers($eventId,$ownerId);
        return response()->json($checkins);
    }
}
