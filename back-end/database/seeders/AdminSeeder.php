<?php

namespace Database\Seeders;

use App\Models\User;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class AdminSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $admin = User::create([
            'email' => 'EMSAdmin@testing.com',
            'first_name' => 'EMS',
            'last_name' => 'Admin',
            'role' => 'admin',
            'password' => 'adminpassword'
        ]);

        $admin->assignRole('admin');
    }
}
