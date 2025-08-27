<?php

namespace App\Http\Controllers;

use App\Http\Requests\StoreEventRequest;
use App\Http\Requests\UpdateEventRequest;
use App\Services\EventService;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class EventController extends Controller
{
    protected $eventService;

    public function __construct(EventService $eventService)
    {
        $this->eventService = $eventService;
    }

    public function index()
    {
        try {
            $events = $this->eventService->getAllEvents();

            return response()->json([
                'status' => 'success',
                'message' => __('messages.events_retrieved'),
                'data' => $events,
            ]);
        } catch (\Exception $e) {
            return response()->json([
                'status' => 'error',
                'message' => __('messages.events_retrieve_failed'),
                'error' => $e->getMessage(),
            ], 500);
        }
    }

    public function show($id)
    {
        try {
            $event = $this->eventService->getEventById($id);

            return response()->json([
                'status' => 'success',
                'message' => __('messages.event_retrieved'),
                'data' => $event,
            ]);
        } catch (\Exception $e) {
            return response()->json([
                'status' => 'error',
                'message' => __('messages.event_retrieve_failed'),
                'error' => $e->getMessage(),
            ], 404);
        }
    }

    public function store(StoreEventRequest $request)
    {
        try {
            $data = $request->validated();

            if ($request->hasFile('banner_image')) {
                $data['banner_image'] = $request->file('banner_image');
            }

            $event = $this->eventService->createEvent($data);

            return response()->json([
                'status' => 'success',
                'message' => __('messages.event_created'),
                'data' => $event,
            ], 201);
        } catch (\Exception $e) {
            return response()->json([
                'status' => 'error',
                'message' => __('messages.event_creation_failed'),
                'error' => $e->getMessage(),
            ], 400);
        }
    }

    public function update(UpdateEventRequest $request, $id)
    {
        try {
            $data = $request->validated();

            if ($request->hasFile('banner_image')) {
                $data['banner_image'] = $request->file('banner_image');
            }

            $event = $this->eventService->updateEvent($id, $data);

            return response()->json([
                'status' => 'success',
                'message' => __('messages.event_updated'),
                'data' => $event,
            ]);
        } catch (\Exception $e) {
            return response()->json([
                'status' => 'error',
                'message' => __('messages.event_update_failed'),
                'error' => $e->getMessage(),
            ], 400);
        }
    }

    public function destroy($id)
    {
        try {
            $this->eventService->deleteEvent($id);

            return response()->json([
                'status' => 'success',
                'message' => __('messages.event_deleted'),
            ]);
        } catch (\Exception $e) {
            return response()->json([
                'status' => 'error',
                'message' => __('messages.event_deletion_failed'),
                'error' => $e->getMessage(),
            ], 400);
        }
    }

    public function listOwnerEvents()
    {
        try {
            $events = $this->eventService->listOwnerEvents();

            return response()->json([
                'status' => 'success',
                'message' => __('messages.owner_events_retrieved'),
                'data' => $events,
            ]);
        } catch (\Exception $e) {
            return response()->json([
                'status' => 'error',
                'message' => __('messages.owner_events_failed'),
                'error' => $e->getMessage(),
            ], 401);
        }
    }

    public function indexByCategory($categoryId)
    {
        try {
            $events = $this->eventService->getEventsByCategory($categoryId);

            return response()->json([
                'status' => 'success',
                'message' => __('messages.events_by_category_retrieved'),
                'data' => $events,
            ]);
        } catch (\Exception $e) {
            return response()->json([
                'status' => 'error',
                'message' => __('messages.events_by_category_failed'),
                'error' => $e->getMessage(),
            ], 400);
        }
    }
  public function searchEvent(Request $request)
{
    
    $request->validate([
        'query' => 'required|string|min:2',
    ]);

    $query = $request->input('query');


    $events = $this->eventService->search($query);

    return response()->json([
        'data' => $events,
    ]);
}
public function filter(Request $request)
{
    try {
        $filters = $request->only([
            'category_id',
            'status',
            'start_date',
            'end_date',
            'type'
        ]);

        $useLocation = $request->boolean('use_location', false); 
        $radius = $request->input('radius', 10); 

        $latitude = null;
        $longitude = null;

        if ($useLocation) {
            $user = Auth::user();
            if ($user->latitude && $user->longitude) {
                $latitude = $user->latitude;
                $longitude = $user->longitude;
            }
        }

        $events = $this->eventService->filterEvent(
            $latitude,
            $longitude,
            $radius,
            $filters
        );

        return response()->json([
            'status' => 'success',
            'message' => 'Events retrieved successfully.',
            'data' => $events,
       
        ]);
    } catch (\Exception $e) {
        return response()->json([
            'status' => 'error',
            'message' => 'Failed to retrieve events.',
            'error' => $e->getMessage(),
        ], 500);
    }
}
  public function analytics($id)
    {
        try {
            $ownerId = Auth::id();
            $stats = $this->eventService->getEventAnalytics($id, $ownerId);

            return response()->json([
                'success' => true,
                'data' => $stats,
            ]);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => $e->getMessage(),
            ], 403);
        }
    }
    

}
