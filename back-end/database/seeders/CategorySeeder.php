<?php

namespace Database\Seeders;

use App\Models\Category;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class CategorySeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {   // categories for events 
        Category::create(['name' => 'Music Concert', 'type' => 'event']);
        Category::create(['name' => 'Charity Match', 'type' => 'event']); 
        Category::create(['name' => 'Technical Conference', 'type' => 'event']); 
        Category::create(['name' => 'Art Exhibition', 'type' => 'event']);
        Category::create(['name' => 'Educational Seminar', 'type' => 'event']);
        Category::create(['name' => 'Festival', 'type' => 'event']);
        Category::create(['name' => 'Workshop', 'type' => 'event']);


          //categories for services 
        Category::create(['name' => 'Venue Rental', 'type' => 'service']); 
        Category::create(['name' => 'Food & Beverage', 'type' => 'service']); 
        Category::create(['name' => 'Photography', 'type' => 'service']); 
        Category::create(['name' => 'Sound & Lighting', 'type' => 'service']);
        Category::create(['name' => 'Security Services', 'type' => 'service']);
        Category::create(['name' => 'Cleaning Services', 'type' => 'service']);
        Category::create(['name' => 'Entertainment', 'type' => 'service']);
    }
}
