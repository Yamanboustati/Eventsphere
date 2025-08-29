<?php

namespace App\Services;

use App\Models\CheckIn;
use App\Models\Event;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Facades\Auth;

class EventService
{
    public function getAllEvents()
    {
        return Event::with(['owner', 'category'])
        ->where('type','public')
        ->latest()
        ->get();
    }

    public function getEventById($id)
    {
        return Event::with(['owner', 'category'])->findOrFail($id);
    }

    public function createEvent(array $data)
    {
        $user = Auth::user();

        if (isset($data['banner_image']) && $data['banner_image']->isValid()) {
            $data['banner_image'] = $data['banner_image']->store('events', 'public');
        }

        $data['owner_id'] = $user->id;

        return Event::create($data);
    }

    public function updateEvent($id, array $data)
    {
        $event = Event::findOrFail($id);

        if (isset($data['banner_image']) && $data['banner_image']->isValid()) {
            if ($event->banner_image) {
                Storage::disk('public')->delete($event->banner_image);
            }
            $data['banner_image'] = $data['banner_image']->store('events', 'public');
        }

        $event->update($data);

        return $event;
    }

    public function deleteEvent($id)
    {
        $event = Event::findOrFail($id);

        if ($event->banner_image) {
            Storage::disk('public')->delete($event->banner_image);
        }

        $event->delete();
    }
public function listOwnerEvents()
{
    $user = Auth::user();
  
    return Event::with('owner','category')
        ->where('owner_id', $user->id)
        ->orderBy('start_datetime', 'desc')
        ->get();
}
    public function getEventsByCategory($categoryId)
{
    return Event::with(['owner', 'category'])
        ->where('category_id', $categoryId)
        ->where('type','public')
        ->latest()
        ->get();
}
public function search($query)
    {
        return Event::with(['owner', 'category'])
        ->where('type','public')
            ->where(function ($q) use ($query) {
                $q->where('title', 'LIKE', "%{$query}%")
                  ->orWhere('description', 'LIKE', "%{$query}%"); 
            })
            ->latest()
            ->get();
    }
 public function filterEvent($latitude = null, $longitude = null, $radius = 10, $filters = [])
{
  
 $query = Event::where('type', 'public');
    
    if ($latitude && $longitude) {
        $query->whereRaw("
            (6371 * acos(
                cos(radians(?)) * cos(radians(latitude)) *
                cos(radians(longitude) - radians(?)) +
                sin(radians(?)) * sin(radians(latitude))
            )) < ?
        ", [$latitude, $longitude, $latitude, $radius]);
    }

    if (!empty($filters['category_id'])) {
        $query->where('category_id', $filters['category_id']);
    }
  
    if (!empty($filters['start_date'])) {
        $query->where('start_date', '>=', $filters['start_date']);
    }
    if (!empty($filters['end_date'])) {
        $query->where('end_date', '<=', $filters['end_date']);
    }

    return $query->with(['owner', 'category'])->latest()->get();

}

public function getEventAnalytics(int $eventId, int $ownerId)
{
    $event = Event::with(['bookings.bookingTickets', 'invitations'])->findOrFail($eventId);

    if ($event->owner_id !== $ownerId) {
        throw new \Exception("You are not the owner of this event.");
    }

    $stats = [
        'event_id' => $event->id,
        'title' => $event->title,
        'type' => $event->type,
    ];

    if ($event->type === 'public') {
        
        $totalTickets = $event->bookings()
            ->with('bookingTickets')
            ->where('payment_status', 'paid')
            ->get()
            ->flatMap->bookingTickets
            ->sum('quantity');

         
        $totalRevenue = $event->bookings()
            ->where('payment_status', 'paid')
            ->sum('cost');

         
        $totalCheckIns = CheckIn::where('event_id', $event->id)->count();

        $stats['total_tickets_sold'] = $totalTickets;
        $stats['total_revenue'] = $totalRevenue;
        $stats['total_checkins'] = $totalCheckIns;
        $stats['attendance_rate'] = $totalTickets > 0 
            ? round(($totalCheckIns / $totalTickets) * 100, 2) . '%' 
            : '0%';
        $stats['remaining_capacity'] = $event->capacity - $totalTickets;

    } else {
      
        $totalInvitations = $event->invitations()->count();
        $acceptedInvitations = $event->invitations()->where('status', 'accepted')->count();

       
        $totalCheckIns = CheckIn::where('event_id', $event->id)->count();

        $stats['total_invitations_sent'] = $totalInvitations;
        $stats['total_invitations_accepted'] = $acceptedInvitations;
        $stats['total_checkins'] = $totalCheckIns;
        $stats['attendance_rate'] = $acceptedInvitations > 0
            ? round(($totalCheckIns / $acceptedInvitations) * 100, 2) . '%'
            : '0%';
        $stats['no_shows'] = $acceptedInvitations - $totalCheckIns;
    }

    return $stats;
}

}
