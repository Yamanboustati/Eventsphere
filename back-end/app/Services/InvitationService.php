<?php

namespace App\Services;
use Spatie\Browsershot\Browsershot;
use Illuminate\Support\Facades\File;
use App\Mail\EventInvitationMail;
use App\Models\Event;
use App\Models\Friendship;
use App\Models\Invitation;
use Illuminate\Http\Exceptions\HttpResponseException;
use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Mail;
use Illuminate\Support\Facades\Storage as FacadesStorage;
use Illuminate\Support\Str;
use SimpleSoftwareIO\QrCode\Facades\QrCode;

class InvitationService{
public function sendInvitation(array $data)
{
$data['token'] = (string) Str::uuid();
$data['status'] = 'pending';
$event = Event::findOrFail($data['event_id']);
   if ($event->type !== 'private') {
    throw new HttpResponseException(response()->json([
        'message' => __('messages.invitations_only_private'), 
    ], 422));
}
$invitation = Invitation::create($data);

$token = $data['token'];
$folder = storage_path("app/public/qrcodes/");

if (!File::exists($folder)) {
    File::makeDirectory($folder, 0755, true);
}

$svgPath = $folder . "{$token}.svg";
$pngPath = $folder . "{$token}.png";


$svg = QrCode::format('svg')->size(300)->margin(5)->generate($token);


File::put($svgPath, $svg);

Browsershot::html($svg)
    ->setNodeBinary('C:\\Program Files\\nodejs\\node.exe')
    ->windowSize(500, 500)
     ->waitUntilNetworkIdle()
    ->save($pngPath);

File::delete($svgPath);


$invitation->qr_code = "{$token}.png";  

$invitation->save();
    $invitation->load(['event.owner']);
    if (!empty($data['email'])) {
        Mail::to($data['email'])->send(new EventInvitationMail($invitation));
    }
 

    return $invitation;
}

    public function acceptInvitation($invitatoinId,$userId){
        $invitation=Invitation::where('id',$invitatoinId)
        ->where('guest_id',$userId)
        ->where('status','pending')
        ->firstOrfail();
         $invitation->update([
            'status'=>'accepted',
            'responded_at' => now(),
         ]);
         return $invitation;
    }
    public function rejectInvitation($invitatoinId,$userId){
    $invitation=Invitation::where('id',$invitatoinId)
        ->where('guest_id',$userId)
        ->where('status','pending')
        ->firstOrfail();
         $invitation->update([
            'status'=>'rejected',
            'responded_at' => now(),
         ]);
         return $invitation;
    }
    public function updateInvitation($invitatoinId,array $data){
        $invitation=Invitation::findOrFail($invitatoinId);
        $invitation->update($data);
        return  $invitation;
    }
    public function deleteInvitation($invitatoinId){
        $invitation=Invitation::where('id',$invitatoinId)
        ->where('status','pending')
        ->firstOrFail();
        $invitation->delete();
        return true;

    }
    public function indexOwnerInvitations($ownerId){
        return Invitation::wherehas('event', function ($query) use ($ownerId){
         $query->where('owner_id',$ownerId);
        })->get();
    }
    public function indexUserInvitations($guestId){
        return Invitation::where('guest_id', $guestId)->get();
    }
    public function showInvitation($invitationId){
         return Invitation::findOrFail($invitationId);
    }
    public function isFriend($userId, $friendId): bool
{
 

   return Friendship::where(function ($query) use ($userId, $friendId) {
        $query->where('user_id', $userId)
              ->where('friend_id', $friendId);
    })->orWhere(function ($query) use ($userId, $friendId) {
        $query->where('user_id', $friendId)
              ->where('friend_id', $userId);
    })->where('status', 'accepted')->exists();
}
 
    public function getAddressFromCoordinates(float $latitude, float $longitude): ?string
    {
        $url = "https://nominatim.openstreetmap.org/reverse";

        $response = Http::withHeaders([
            'User-Agent' => 'YourAppName/1.0 (your-email@example.com)', // Update this with your info
        ])->get($url, [
            'format' => 'json',
            'lat' => $latitude,
            'lon' => $longitude,
            'addressdetails' => 1,
        ]);

        if ($response->successful()) {
            $data = $response->json();
            return $data['display_name'] ?? null;
        }

        return null;
    }

}