<?php

namespace Database\Seeders;

use App\Models\Ticket;
use App\Models\Event;
use Illuminate\Database\Seeder;
use Illuminate\Support\Carbon;

class TicketSeeder extends Seeder
{
    public function run(): void
    {
        $event1 = Event::where('title', 'Live Beats Music Festival')->first();
        $event2 = Event::where('title', 'Hope Soccer Charity Match')->first();
        $event3 = Event::where('title', 'TechForward 2025')->first();
        $event4 = Event::where('title', 'Colors of the Emirates')->first();
        $event5 = Event::where('title', 'Future Learning Summit')->first();

        // Event 1 tickets
        Ticket::create([
            'event_id' => $event1->id,
            'type' => 'Standard Pass',
            'price' => 30,
            'quantity' => 200,
            'available_from' => Carbon::now(),
            'available_until' => Carbon::now()->addDays(7),
        ]);
        Ticket::create([
            'event_id' => $event1->id,
            'type' => 'VIP Pass',
            'price' => 70,
            'quantity' => 100,
            'available_from' => Carbon::now(),
            'available_until' => Carbon::now()->addDays(7),
        ]);

        // Event 2 tickets
        Ticket::create([
            'event_id' => $event2->id,
            'type' => 'General Admission',
            'price' => 20,
            'quantity' => 500,
            'available_from' => Carbon::now(),
            'available_until' => Carbon::now()->addDays(10),
        ]);
        Ticket::create([
            'event_id' => $event2->id,
            'type' => 'VIP Lounge',
            'price' => 50,
            'quantity' => 200,
            'available_from' => Carbon::now(),
            'available_until' => Carbon::now()->addDays(10),
        ]);

        // Event 3 tickets
        Ticket::create([
            'event_id' => $event3->id,
            'type' => 'Conference Entry',
            'price' => 100,
            'quantity' => 300,
            'available_from' => Carbon::now(),
            'available_until' => Carbon::now()->addDays(5),
        ]);
        Ticket::create([
            'event_id' => $event3->id,
            'type' => 'Speaker Access',
            'price' => 180,
            'quantity' => 100,
            'available_from' => Carbon::now(),
            'available_until' => Carbon::now()->addDays(5),
        ]);

        // Event 4 tickets
        Ticket::create([
            'event_id' => $event4->id,
            'type' => 'Exhibit Entry',
            'price' => 15,
            'quantity' => 150,
            'available_from' => Carbon::now(),
            'available_until' => Carbon::now()->addDays(6),
        ]);
        Ticket::create([
            'event_id' => $event4->id,
            'type' => 'Guided Tour',
            'price' => 35,
            'quantity' => 60,
            'available_from' => Carbon::now(),
            'available_until' => Carbon::now()->addDays(6),
        ]);

        // Event 5 tickets
        Ticket::create([
            'event_id' => $event5->id,
            'type' => 'Student Access',
            'price' => 10,
            'quantity' => 200,
            'available_from' => Carbon::now(),
            'available_until' => Carbon::now()->addDays(4),
        ]);
        Ticket::create([
            'event_id' => $event5->id,
            'type' => 'Professional Pass',
            'price' => 40,
            'quantity' => 100,
            'available_from' => Carbon::now(),
            'available_until' => Carbon::now()->addDays(4),
        ]);
    }
}
