<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    
    public function up(): void
    {
       
            Schema::create('users', function (Blueprint $table) {
                $table->id();
                $table->string('first_name');
                $table->string('last_name');
                $table->string('profile_photo')->nullable();
                $table->string('email')->unique();
                $table->string('password');
                $table->decimal('longitude', 10, 7)->nullable();
                $table->decimal('latitude', 10, 7)->nullable();
                $table->string('phone_number')->nullable();
                $table->string('otp_code')->nullable();
                $table->timestamp('otp_expires_at')->nullable();
                $table->boolean('is_verified')->default(false);
                $table->timestamps();
            });

    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('users');
        Schema::dropIfExists('password_reset_tokens');
        Schema::dropIfExists('sessions');
    }
};
