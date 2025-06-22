<?php

namespace App\Http\Controllers;

use App\Http\Requests\StoreEventRequest;
use App\Http\Requests\UpdateEventRequest;
use App\Services\EventService;
use Illuminate\Http\Request;

class EventController extends Controller
{
    protected $eventService;

    public function __construct(EventService $eventService)
    {
        $this->eventService = $eventService;
    }

    public function index()
    {
        $events = $this->eventService->getAllEvents();
        return response()->json($events);
    }

    public function show($id)
    {
        $event = $this->eventService->getEventById($id);
        return response()->json($event);
    }

    public function store(StoreEventRequest $request)
    {
        $data = $request->validated();

        // Pass uploaded file object to service
        if ($request->hasFile('banner_image')) {
            $data['banner_image'] = $request->file('banner_image');
        }

        $event = $this->eventService->createEvent($data);
        return response()->json(['message' => 'Created successfully', 'event' => $event], 201);
    }

    public function update(UpdateEventRequest $request, $id)
    {
        $data = $request->validated();

        if ($request->hasFile('banner_image')) {
            $data['banner_image'] = $request->file('banner_image');
        }

        $event = $this->eventService->updateEvent($id, $data);
        return response()->json(['message' => 'Updated successfully', 'event' => $event]);
    }

    public function destroy($id)
    {
        $this->eventService->deleteEvent($id);
        return response()->json(['message' => 'Deleted successfully']);
    }

    public function showOwnerEvents()
    {
        $events = $this->eventService->getOwnerEvents();
        return response()->json($events);
    }
    public function indexByCategory($categoryId)
{
    $events = $this->eventService->getEventsByCategory($categoryId);
    return response()->json($events);
}

}
