<?php

namespace App\Services;

use App\Models\Booking;
use App\Models\CheckIn;
use App\Models\Invitation;

class CheckInService
{
    public function checkInByToken(string $token, int $ownerId)
    {
        $booking = Booking::where('qr_token', $token)->first();

        if ($booking) {
            if ($booking->event->owner_id !== $ownerId) {
                throw new \Exception("You are not the owner of this event.");
            }

            if (CheckIn::where('booking_id', $booking->id)->exists()) {
                throw new \Exception("Guest is already checked in.");
            }

            $booking->update(['checked_in' => true]);

            return CheckIn::create([
                'owner_id'      => $ownerId,
                'user_id'       => $booking->user_id,
                'event_id'      => $booking->event_id,
                'booking_id'    => $booking->id,
                'checked_in_at' => now(),
            ]);
        }

        $invitation = Invitation::where('token', $token)->first();

        if ($invitation) {
            if ($invitation->event->owner_id !== $ownerId) {
                throw new \Exception("You are not the owner of this event.");
            }

            if ($invitation->status !== 'accepted') {
                throw new \Exception("Invitation must be accepted before check-in.");
            }

            if (CheckIn::where('invitation_id', $invitation->id)->exists()) {
                throw new \Exception("Guest is already checked in.");
            }

            return CheckIn::create([
                'owner_id'      => $ownerId,
                'user_id'      => $invitation->guest_id,
                'event_id'      => $invitation->event_id,
                'invitation_id' => $invitation->id,
                'checked_in_at' => now(),
            ]);
        }

        throw new \Exception("Invalid QR token.");
    }
    public function listCheckInUsers(int $eventId ,int $ownerId){
        $checkIns=CheckIn::where('event_id',$eventId)
        ->where('owner_id',$ownerId)
        ->get();
        return $checkIns;
    }
}
