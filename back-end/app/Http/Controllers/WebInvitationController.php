<?php

namespace App\Http\Controllers;

use App\Mail\EventQrCodeMail;
use App\Models\Invitation;
use App\Services\InvitationService;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Mail;

class WebInvitationController extends Controller
{  protected $invitationService;

    public function __construct(InvitationService $invitationService)
    {
        $this->invitationService = $invitationService;
    }
    public function showResponseForm($token){
        $invitation=Invitation::where('token',$token)
        ->where('status','pending')
         ->with('event.owner')
        ->firstOrFail();
         $address = null;
        if ($invitation->event && $invitation->event->latitude && $invitation->event->longitude) {
            $address = $this->invitationService->getAddressFromCoordinates(
                $invitation->event->latitude,
                $invitation->event->longitude
            );
        }

         return view('web.invitation_response', compact('invitation','address'));
    }
    public function handleResponse(Request $request,$token){
         $invitation=Invitation::where('token',$token)
        ->where('status','pending')
        ->firstOrFail();
        $request->validate(['response' => 'required|in:accepted,rejected']);
        $invitation->update([
            'status' => $request->response,
            'responded_at' => now(),
        ]);

        if ($request->response === 'accepted') {
            Mail::to($invitation->email)->send(new EventQrCodeMail($invitation));
        }

        return view('web.invitation_thankyou', ['status' => $request->response]);
    
    }
}
