<?php

namespace App\Http\Controllers;

use App\Http\Requests\StoreTicketRequest;
use App\Http\Requests\UpdateTicketRequest;
use App\Models\Event;
use App\Models\Ticket;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class TicketController extends Controller
{
  public function indexForUser($eventId){
    $tickets=Ticket::where('event_id',$eventId)
                     ->where('quantity','>',0)
                    ->where('available_from', '<=', now())
                    ->where('available_until', '>=', now())
                    ->get();

                      return response()->json(['tickets'=>$tickets]);
  }
  public function indexForOwner($eventId){
    $user=Auth::user();
    $event = Event::where('id', $eventId)
                  ->where('owner_id', $user->id)
                  ->firstOrFail();
                  $tickets=$event->tickets()->withCount('bookings')->get();
                  return response()->json(['tickets' => $tickets]);
  }

      public function show($id)
    {
        $ticket = Ticket::findOrFail($id);
        
        return response()->json($ticket);
    }


    public function store(StoreTicketRequest $request ,$eventId){
        $user=Auth::user();
        $event=Event::where('id',$eventId)->where('owner_id',$user->id)->firstOrFail();
        $data=$request->validated();
        $data['event_id']=$event->id;
        $ticket=Ticket::create($data);
       return response()->json(['message' => 'Ticket created successfully', 'ticket' => $ticket], 201);
    }
    public function update(UpdateTicketRequest $request ,$id){
        $user=Auth::user();
        $ticket=Ticket::withCount('bookings')->findOrFail($id);
        
        if ($ticket->bookings_count > 0) {
            return response()->json(['error' => 'Cannot update ticket with existing bookings'], 400);
        }

        $data = $request->validated();

        $ticket->update($data);

        return response()->json(['message' => 'Ticket updated successfully', 'ticket' => $ticket]);
    }
        public function destroy($id)
    {
        $ticket = Ticket::withCount('bookings')->findOrFail($id);
       

        if ($ticket->bookings_count > 0) {
            return response()->json(['error' => 'Cannot delete ticket with existing bookings'], 400);
        }

        $ticket->delete();

        return response()->json(['message' => 'Ticket deleted successfully']);
    }
}
