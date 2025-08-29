<?php

namespace App\Http\Controllers;

use RuntimeException;
use App\Http\Requests\StoreTicketRequest;
use App\Http\Requests\UpdateTicketRequest;
use App\Services\TicketService;
use Illuminate\Http\Request;

class TicketController extends Controller
{
    protected $ticketService;

    public function __construct(TicketService $ticketService)
    {
        $this->ticketService = $ticketService;
    }

    public function indexForUser($eventId)
    {
        $tickets = $this->ticketService->getAvailableTicketsForUser($eventId);

        return response()->json([ 'message' => __('messages.tickets_listed_successfully'),
        'tickets' => $tickets]);
    }

    public function indexForOwner($eventId)
    {
        $tickets = $this->ticketService->getTicketsForOwner($eventId);

        return response()->json([ 'message' => __('messages.tickets_listed_successfully'),
        'tickets' => $tickets]);
    }

    public function show($id)
    {
        $ticket = $this->ticketService->getTicketById($id);

        return response()->json(['message' => __('messages.ticket_details'),
        'ticket' => $ticket]);
    }

    public function store(StoreTicketRequest $request, $eventId)
    {
        $ticket = $this->ticketService->createTicket($eventId, $request->validated());

        return response()->json([
           'message' => __('messages.ticket_created_successfully'),
            'ticket' => $ticket
        ], 201);
    }

    public function update(UpdateTicketRequest $request, $id)
    {
        try {
            $ticket = $this->ticketService->updateTicket($id, $request->validated());

            return response()->json([
                 'message' => __('messages.ticket_updated_successfully'),
                'ticket' => $ticket
            ]);
        } catch (\RuntimeException $e) {
            return response()->json([    'message' => __('messages.ticket_update_failed'),
            'error' => $e->getMessage()], 400);
        }
    }

    public function destroy($id)
    {
        try {
            $this->ticketService->deleteTicket($id);

            return response()->json([ 'message' => __('messages.ticket_deleted_successfully'),]);
        } catch (\RuntimeException $e) {
            return response()->json(['message' => __('messages.ticket_delete_failed'),
            'error' => $e->getMessage()], 400);
        }
    }
}
