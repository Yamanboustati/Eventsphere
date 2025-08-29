<?php

namespace App\Services;

use RuntimeException;
use App\Models\Event;
use App\Models\Ticket;
use Illuminate\Support\Facades\Auth;

class TicketService
{
    public function getAvailableTicketsForUser(int $eventId)
{
    $now = now();

    $event = Event::where('id', $eventId)
                  ->where('type', 'public')
                  ->firstOrFail();

    return $event->tickets()
        ->where('available_from', '<=', $now)
        ->where('available_until', '>=', $now)
        ->get()
        ->filter(fn ($ticket) =>
            ($ticket->quantity - $ticket->bookingTickets()->sum('quantity')) > 0
        )
        ->values();
}
    public function getTicketsForOwner(int $eventId)
    {
        $user = Auth::user();

        $event = Event::where('id', $eventId)
                      ->where('owner_id', $user->id)
                      ->where('type', 'public')
                      ->firstOrFail();

        return $event->tickets()->withCount('bookingTickets')->get();
    }

    public function getTicketById(int $id): Ticket
    {
        return Ticket::findOrFail($id);
    }

    public function createTicket(int $eventId, array $data): Ticket
    {
        $user = Auth::user();

        $event = Event::where('id', $eventId)
                      ->where('owner_id', $user->id)
                         ->where('type', 'public')
                      ->firstOrFail();

        $data['event_id'] = $event->id;

        return Ticket::create($data);
    }

    public function updateTicket(int $id, array $data): Ticket
    {
        $ticket = Ticket::withCount('bookingTickets')->findOrFail($id);

        if ($ticket->bookingTickets_count > 0) {
            throw new RuntimeException('Cannot update ticket with existing bookings');
        }

        $ticket->update($data);

        return $ticket;
    }

    public function deleteTicket(int $id): void
    {
        $ticket = Ticket::withCount('bookingTickets')->findOrFail($id);

        if ($ticket->bookingTickets_count > 0) {
            throw new RuntimeException('Cannot delete ticket with existing bookings');
        }

        $ticket->delete();
    }
}
