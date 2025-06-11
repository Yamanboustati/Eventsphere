<?php

namespace Database\Seeders;

use App\Models\User;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class UserSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $admin = User::create([
            'email' => 'EMSUser@testing.com',
            'first_name' => 'EMS',
            'last_name' => 'User',
            'role' => 'user',
            'password' => 'userpassword'
        ]);
       $admin->wallet()->create([
    'balance' => 999.9,
    'loyalty_points' => 0,
]);

        $admin->assignRole('user');
    }
}
