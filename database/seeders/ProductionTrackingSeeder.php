<?php

namespace Database\Seeders;

use App\Enums\UserRole;
use App\Models\Store;
use App\Models\User;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;

/**
 * Local tracking fixtures for the production PR/PO scenario.
 *
 * The production dump is intentionally imported separately so this seeder
 * never overwrites production or existing local identity records.
 */
class ProductionTrackingSeeder extends Seeder
{
    public function run(): void
    {
        $admin = User::query()->updateOrCreate(
            ['email' => 'admin@tulola.test'],
            [
                'name' => 'Development Super Admin',
                'password' => Hash::make('password'),
                'role' => UserRole::SUPER_ADMIN,
                'is_active' => true,
                'email_verified_at' => now(),
            ],
        );
        DB::table('users')->where('id', $admin->id)->update([
            'password' => Hash::make('password'),
            'is_active' => true,
        ]);

        $picIds = [];
        foreach ([
            ['code' => 'TOKO-FIRLABS', 'name' => 'Toko Firlabs', 'address' => 'Jakarta'],
            ['code' => 'TOKO-FIROSMALIK', 'name' => 'Toko Firosmalik', 'address' => 'Jakarta'],
        ] as $storeData) {
            $store = Store::query()->updateOrCreate(
                ['code' => $storeData['code']],
                [...$storeData, 'is_active' => true],
            );

            $email = $store->code === 'TOKO-FIRLABS'
                ? 'firlabs4@gmail.com'
                : 'firosmalik.job@gmail.com';

            $user = User::query()->updateOrCreate(
                ['email' => $email],
                [
                    'name' => $store->name,
                    'password' => Hash::make('password'),
                    'role' => UserRole::STORE_PIC,
                    'is_active' => true,
                    'email_verified_at' => now(),
                ],
            );
            DB::table('users')->where('id', $user->id)->update([
                'password' => Hash::make('password'),
                'is_active' => true,
            ]);

            $store->users()->syncWithoutDetaching([
                $user->id => ['is_pic' => true, 'is_active' => true],
            ]);
            $picIds[] = ['store_id' => $store->id, 'user_id' => $user->id];
        }

        // Re-home imported request rows to the two local PIC stores. This keeps
        // imported PRs actionable after the production identity tables are skipped.
        $requestIds = DB::table('purchase_requests')->orderBy('id')->pluck('id');
        foreach ($requestIds as $index => $requestId) {
            $target = $picIds[$index % count($picIds)];
            DB::table('purchase_requests')->where('id', $requestId)->update([
                'store_id' => $target['store_id'],
                'requested_by' => $target['user_id'],
            ]);
        }

        if (DB::getSchemaBuilder()->hasColumn('purchase_orders', 'created_by')) {
            DB::table('purchase_orders')->update(['created_by' => $admin->id]);
        }
    }
}
