<?php

namespace Database\Seeders;

use App\Models\Category;
use App\Models\Event;
use App\Models\User;
use Illuminate\Database\Seeder;
use Illuminate\Support\Str;
use Illuminate\Support\Carbon;

class EventSeeder extends Seeder
{
    public function run(): void
    {
        $eventDefinitions = [
            'linda.wilson@example.com' => [
                'category' => 'Music Concert',
                'title' => 'Live Beats Music Festival',
                'description' => 'An energetic night with top artists and DJs performing live.',
                'lat' => 25.2048,
                'lng' => 55.2708,
                'capacity' => 500,
                'is_charity' => false,
                'type' => 'public',
            ],
            'william.taylor@example.com' => [
                'category' => 'Charity Match',
                'title' => 'Hope Soccer Charity Match',
                'description' => 'Fundraising event featuring celebrity soccer players.',
                'lat' => 25.2769,
                'lng' => 55.2962,
                'capacity' => 1000,
                'is_charity' => true,
                'type' => 'public',
            ],
            'barbara.anderson@example.com' => [
                'category' => 'Technical Conference',
                'title' => 'TechForward 2025',
                'description' => 'Annual gathering of industry leaders and innovators.',
                'lat' => 25.1972,
                'lng' => 55.2744,
                'capacity' => 800,
                'is_charity' => false,
                'type' => 'public',
            ],
            'james.thomas@example.com' => [
                'category' => 'Art Exhibition',
                'title' => 'Colors of the Emirates',
                'description' => 'Celebrating local and international art in Dubai.',
                'lat' => 25.2528,
                'lng' => 55.3644,
                'capacity' => 300,
                'is_charity' => false,
                'type' => 'public',
            ],
            'susan.moore@example.com' => [
                'category' => 'Educational Seminar',
                'title' => 'Future Learning Summit',
                'description' => 'Exploring innovations in education and technology.',
                'lat' => 25.1461,
                'lng' => 55.1858,
                'capacity' => 400,
                'is_charity' => false,
                'type' => 'public',
            ],
        ];

        foreach ($eventDefinitions as $email => $eventData) {
            $user = User::where('email', $email)->first();
            $category = Category::where('name', $eventData['category'])->first();

            if ($user && $category) {
                $slugifiedTitle = Str::slug($eventData['title']); 
                
                $bannerImage = 'events/' . $slugifiedTitle . '.jpg';
         
                Event::create([
                    'owner_id' => $user->id,
                    'category_id' => $category->id,
                    'title' => $eventData['title'],
                    'description' => $eventData['description'],
                    'latitude' => $eventData['lat'],
                    'longitude' => $eventData['lng'],
                    'banner_image' => $bannerImage,
                    'capacity' => $eventData['capacity'],
                    'is_charity' => $eventData['is_charity'],
                    'type' => $eventData['type'],
                    'start_datetime' => Carbon::now()->addDays(10)->setHour(18),
                    'end_datetime' => Carbon::now()->addDays(10)->setHour(23),
                    'status' => 'active',
                ]);
            }
        }
    }
}
