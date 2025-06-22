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
        // Get IDs of service-type categories
        $serviceCategoryIds = \App\Models\Category::where('type', 'service')->pluck('id')->toArray();

        for ($i = 1; $i <= 5; $i++) {
            // Create a user
            $user = User::create([
                'first_name'   => "UserFirstName$i",
                'last_name'    => "UserLastName$i",
                'role'         => 'user',
                'email'        => "user{$i}@example.com",
                'password'     => Hash::make('password'),
                'longitude'    => null,
                'latitude'     => null,
                'phone_number' => '1234567890',
                'is_verified'  => true,
            ]);

            $user->assignRole('user');

            // Create a service with longitude and latitude instead of location
            $service = Service::create([
                'provider_id' => $user->id,
                'category_id' => $serviceCategoryIds[array_rand($serviceCategoryIds)],
                'name'        => "Service $i",
                'description' => "Description for Service $i",
                'photo'       => null,
                'longitude'   => 36.80 + ($i * 0.01), // Example longitude
                'latitude'    => -1.30 + ($i * 0.01), // Example latitude
                'is_available'=> true,
            ]);

            // Create 3 products for each service
            for ($j = 1; $j <= 3; $j++) {
                Product::create([
                    'name'       => "Product {$j} of Service {$i}",
                    'service_id' => $service->id,
                    'price'      => rand(10, 100),
                    'photo'      => null,
                    'quantity'   => rand(1, 20),
                    'status'     => 'active',
                ]);
            }
        }
    }
}
