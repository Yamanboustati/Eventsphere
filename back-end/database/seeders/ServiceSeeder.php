<?php

namespace Database\Seeders;

use App\Models\Service;
use App\Models\User;
use App\Models\Category;
use Illuminate\Database\Seeder;
use Illuminate\Support\Str;

class ServiceSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $services = [
            [
                'email' => 'john.doe@example.com',
                'category' => 'Venue Rental',
                'name' => 'Grand Hall Event Venue',
                'description' => 'Spacious and elegant venue for weddings, conferences, and events.',
                'lat' => 25.276987,
                'lng' => 55.296249,
            ],
            [
                'email' => 'jane.smith@example.com',
                'category' => 'Food & Beverage',
                'name' => 'Aria Dining',
                'description' => 'Delicious custom menus for all kinds of events.',
                'lat' => 25.204849,
                'lng' => 55.270783,
            ],
            [
                'email' => 'robert.johnson@example.com',
                'category' => 'Photography',
                'name' => 'Moments Captured Photography',
                'description' => 'Professional photography for weddings, parties, and corporate events.',
                'lat' => 25.197197,
                'lng' => 55.274376,
            ],
            [
                'email' => 'emily.davis@example.com',
                'category' => 'Sound & Lighting',
                'name' => 'ProSound & Light Experts',
                'description' => 'High-quality sound and lighting setups for concerts and large events.',
                'lat' => 25.252778,
                'lng' => 55.364444,
            ],
            [
                'email' => 'michael.brown@example.com',
                'category' => 'Security Services',
                'name' => 'Elite Guard Security Team',
                'description' => 'Licensed and trained security staff for private and public events.',
                'lat' => 25.146111,
                'lng' => 55.185833,
            ],
        ];

        foreach ($services as $serviceData) {
            $user = User::where('email', $serviceData['email'])->first();
            $category = Category::where('name', $serviceData['category'])->first();

            if ($user && $category) {
                $photoFileName = Str::slug($serviceData['name']) . '.jpg'; 
                $photoPath = 'services/' . $photoFileName;

                Service::create([
                    'provider_id' => $user->id,
                    'category_id' => $category->id,
                    'name' => $serviceData['name'],
                    'description' => $serviceData['description'],
                    'photo' => $photoPath,
                    'latitude' => $serviceData['lat'],
                    'longitude' => $serviceData['lng'],
                    'is_available' => true,
                ]);
            }
        }
    }
}
