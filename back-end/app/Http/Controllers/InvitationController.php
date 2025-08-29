<?php

namespace App\Http\Controllers;

use App\Services\InvitationService;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class InvitationController extends Controller
{
    protected $invitationService;

    public function __construct(InvitationService $invitationService)
    {
        $this->invitationService = $invitationService;
    }

 public function send(Request $request)

    {

        $request->validate([
            'event_id' => 'required|exists:events,id',
            'guest_id' => 'nullable|exists:users,id', 
            'email' => 'nullable|email',             
            'description' => 'nullable|string|max:255',
            'type' => 'nullable|string|max:100',

        ]);
     
        if (empty($request->input('guest_id')) && empty($request->input('email'))) {
            return response()->json([
                'message' => __('messages.invitation_guest_or_email_required'),
            ], 422); 
        }
        if (!empty($request->input('guest_id')) && !empty($request->input('email'))) {
            return response()->json([
                  'message' => __('messages.invitation_guest_and_email_conflict'),
            ], 422);

        }
        $ownerId = Auth::id(); 

        $data = $request->only(['event_id', 'description', 'type']);

        if (!empty($request->input('guest_id'))) {

            $data['guest_id'] = $request->input('guest_id');

        } elseif (!empty($request->input('email'))) {
            $data['email'] = $request->input('email');
        }     
        $invitation = $this->invitationService->sendInvitation($data);
      return response()->json([
          'message' => __('messages.invitation_sent'),
            'invitation' => $invitation,
        ]);

    }



    public function accept($id)
    {
        $invitation = $this->invitationService->acceptInvitation($id, Auth::id());

        return response()->json([
             'message' => __('messages.invitation_accepted'),
            'invitation' => $invitation,
        ]);
    }

    public function reject($id)
    {
        $invitation = $this->invitationService->rejectInvitation($id, Auth::id());

        return response()->json([
          'message' => __('messages.invitation_rejected'),
            'invitation' => $invitation,
        ]);
    }

    public function update(Request $request, $id)
    {      
          $request->validate([
        'description' => 'nullable|string|max:255',
        'type' => 'nullable|string|max:100',
       
    ]);

    $invitation = $this->invitationService->updateInvitation($id, $request->only(['description', 'type']));

        return response()->json([
           'message' => __('messages.invitation_updated'),
            'invitation' => $invitation,
        ]);
    }

    public function destroy($id)
    {
        $this->invitationService->deleteInvitation($id);

        return response()->json([ 'message' => __('messages.invitation_deleted'),]);
    }

    public function indexMyInvitations()
    {
        $userId = Auth::id();
        $invitations = $this->invitationService->indexUserInvitations($userId);

        return response()->json(['message' => __('messages.my_invitations_list'),
        'invitations' => $invitations]);
    }

    public function indexEventInvitations()
    {
        $userId = Auth::id();
        $invitations = $this->invitationService->indexOwnerInvitations($userId);

        return response()->json([  'message' => __('messages.event_invitations_list'),
        'invitations' => $invitations]);
    }

    public function show($id)
    {
        $invitation = $this->invitationService->showInvitation($id);

        return response()->json(['message' => __('messages.invitation_details'),
        'invitation' => $invitation]);
    }
}
