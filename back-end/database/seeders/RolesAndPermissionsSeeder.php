<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use Spatie\Permission\Models\Permission;
use Spatie\Permission\Models\Role;
use Spatie\Permission\PermissionRegistrar;

class RolesAndPermissionsSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        app()[PermissionRegistrar::class]->forgetCachedPermissions();

        // Create Permissions
        $permissions = [
            'events-add',
            'services-add',
        ];

        foreach ($permissions as $permissionName) {
            Permission::create(['guard_name' => 'web', 'name' => $permissionName]);
            Permission::create(['guard_name' => 'api', 'name' => $permissionName]);
        }

        // Create roles
        $roles = ['user', 'admin'];

        foreach ($roles as $role) {
            Role::create(['name' => $role, 'guard_name' => 'web']);
            Role::create(['name' => $role, 'guard_name' => 'api']);
        }

        // Assign permissions to roles
        $admin = Role::where('name', 'admin')->first();
        $admin->givePermissionTo([
            'events-add',
            'services-add'
        ]);
    }
}
