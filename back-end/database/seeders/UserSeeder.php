<?php

namespace Database\Seeders;

use App\Models\User;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;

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
    
       $users = [
            [
                'first_name' => 'John',
                'last_name' => 'Doe',
                'email' => 'john.doe@example.com',
            ],
            [
                'first_name' => 'Jane',
                'last_name' => 'Smith',
                'email' => 'jane.smith@example.com',
            ],
            [
                'first_name' => 'Robert',
                'last_name' => 'Johnson',
                'email' => 'robert.johnson@example.com',
            ],
            [
                'first_name' => 'Emily',
                'last_name' => 'Davis',
                'email' => 'emily.davis@example.com',
            ],
            [
                'first_name' => 'Michael',
                'last_name' => 'Brown',
                'email' => 'michael.brown@example.com',
            ],
            [
                'first_name' => 'Linda',
                'last_name' => 'Wilson',
                'email' => 'linda.wilson@example.com',
            ],
            [
                'first_name' => 'William',
                'last_name' => 'Taylor',
                'email' => 'william.taylor@example.com',
            ],
            [
                'first_name' => 'Barbara',
                'last_name' => 'Anderson',
                'email' => 'barbara.anderson@example.com',
            ],
            [
                'first_name' => 'James',
                'last_name' => 'Thomas',
                'email' => 'james.thomas@example.com',
            ],
            [
                'first_name' => 'Susan',
                'last_name' => 'Moore',
                'email' => 'susan.moore@example.com',
            ],
        ];

        foreach ($users as $userData) {
            $user = User::create([
                'email' => $userData['email'],
                'first_name' => $userData['first_name'],
                'last_name' => $userData['last_name'],
                'role' => 'user',
                'password' => Hash::make('userpassword'), 
            ]);

            $user->wallet()->create([
                'balance' => 999.9,
                'loyalty_points' => 0,
            ]);

            $user->assignRole('user');
        }
    }
}
