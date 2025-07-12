<?php

namespace App\Services;

use App\Models\Event;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Facades\Auth;

class EventService
{
    public function getAllEvents()
    {
        return Event::with(['owner', 'category'])->latest()->get();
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
        ->latest()
        ->get();
}

}
