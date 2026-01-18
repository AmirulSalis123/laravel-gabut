<?php

namespace Database\Seeders;

use App\Models\User;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;
use App\Models\Buku;

class DatabaseSeeder extends Seeder
{
    use WithoutModelEvents;

    /**
     * Seed the application's database.
     */
    public function run(): void
    {
        // User::factory(10)->create();

        /** User::factory()->create([
        *       'name' => 'Ika Farikha',
        *       'email' => 'fika1717@gmail.com',
        *       'password' => Hash::make('12345678'),
        *   ]); */

        Buku::factory()->count(50)->create();
    }
}
