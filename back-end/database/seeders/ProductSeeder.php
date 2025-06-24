<?php

namespace Database\Seeders;

use App\Models\Product;
use App\Models\Service;
use Illuminate\Database\Seeder;
use Illuminate\Support\Str;

class ProductSeeder extends Seeder
{
    public function run(): void
    {
        $products = [
            'Grand Hall Event Venue' => [
                [
                    'name' => 'Golden Hall',
                    'price' => 2500,
                    'description' => 'A luxurious hall with elegant chandeliers, premium seating, and state-of-the-art acoustics—perfect for large-scale events.',
                ],
                [
                    'name' => 'Silver Hall',
                    'price' => 1800,
                    'description' => 'A stylish, mid-sized venue featuring modern décor and versatile lighting for weddings, conferences, and parties.',
                ],
            ],
            'Aria Dining' => [
                [
                    'name' => 'Premium Buffet Menu',
                    'price' => 35.5,
                    'description' => 'An extensive buffet offering gourmet dishes, international cuisines, and elegant presentation for upscale events.',
                ],
                [
                    'name' => 'Dessert buffet',
                    'price' => 28.0,
                    'description' => 'A sweet selection of artisan desserts, pastries, and custom confections designed to wow your guests.',
                ],
            ],
            'Moments Captured Photography' => [
                [
                    'name' => 'Event Branding/Marketing Photography',
                    'price' => 1200,
                    'description' => 'Professional photography services to capture branding, sponsor booths, and audience interaction for event marketing.',
                ],
                [
                    'name' => 'Venue Photography',
                    'price' => 750,
                    'description' => 'High-resolution venue shots before and during the event to showcase layout, lighting, and ambiance.',
                ],
            ],
            'ProSound & Light Experts' => [
                [
                    'name' => 'Concert Sound System',
                    'price' => 1500,
                    'description' => 'A high-power audio system engineered for concerts, ensuring clear sound across large venues.',
                ],
                [
                    'name' => 'LED Lighting Setup',
                    'price' => 950,
                    'description' => 'Dynamic LED lighting for stage effects, ambient mood, and customized light shows tailored to your event.',
                ],
            ],
            'Elite Guard Security Team' => [
                [
                    'name' => 'Full-Day Event Security',
                    'price' => 600,
                    'description' => 'Comprehensive security coverage from entry to exit, including crowd control and VIP protection.',
                ],
                [
                    'name' => 'Night Shift Guard Service',
                    'price' => 400,
                    'description' => 'Trained guards to monitor venues during overnight hours, ensuring equipment and property safety.',
                ],
            ],
        ];

        foreach ($products as $serviceName => $productList) {
            $service = Service::where('name', $serviceName)->first();
            if (!$service) continue;

            $serviceSlug = Str::slug($serviceName);

            foreach ($productList as $productData) {
                $productSlug = Str::slug($productData['name']);
                $photoPath = "product/{$serviceSlug}/{$productSlug}.jpg";

                Product::create([
                    'name' => $productData['name'],
                    'service_id' => $service->id,
                    'price' => $productData['price'],
                    'photo' => $photoPath,
                    'quantity' => 1,
                    'status' => 'active',
                    'description' => $productData['description'],
                ]);
            }
        }
    }
}
