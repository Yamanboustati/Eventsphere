<?php

namespace Database\Seeders;

use App\Models\User;
use App\Models\Service;
use App\Models\Product;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;

class UserServiceProductSeeder extends Seeder
{
    public function run(): void
    {
        // Let's assume you already have categories created (like from your CategorySeeder)
        // We'll pick a category_id randomly from the service-type categories
        $serviceCategoryIds = \App\Models\Category::where('type', 'service')->pluck('id')->toArray();

        for ($i = 1; $i <= 5; $i++) {
            // Create a user
            $user = User::create([
                'first_name' => "UserFirstName$i",
                'last_name' => "UserLastName$i",
               'role' => 'user',
                'email' => "user{$i}@example.com",
                'password' => Hash::make('password'), // default password
                'longitude' => null,
                'latitude' => null,
                'phone_number' => '1234567890',
                'is_verified' => true,
             
            ]);
     $user->assignRole('user');
            // Create a service for that user
            $service = Service::create([
                'provider_id' => $user->id,
                'category_id' => $serviceCategoryIds[array_rand($serviceCategoryIds)],
                'name' => "Service $i",
                'description' => "Description for Service $i",
                'photo' => null,
                'location' => "Location $i",
                'is_available' => true,
            ]);

            // Create 3 products for that service
            for ($j = 1; $j <= 3; $j++) {
                Product::create([
                    'name' => "Product {$j} of Service {$i}",
                    'service_id' => $service->id,
                    'price' => rand(10, 100), // random price between 10 and 100
                    'photo' => null,
                    'quantity' => rand(1, 20),
                    'status' => 'active',
                ]);
            }
        }
    }
}
