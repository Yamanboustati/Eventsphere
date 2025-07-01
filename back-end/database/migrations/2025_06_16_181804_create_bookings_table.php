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
        Schema::create('bookings', function (Blueprint $table) {
               $table->id();
               $table->foreignId('user_id')->constrained()->onDelete('cascade');
               $table->foreignId('event_id')->constrained()->onDelete('cascade');
               $table->string('qr_token')->unique()->nullable();
               $table->string('qr_code')->nullable();
               $table->decimal('cost',10,2);
               
               $table->enum('status', ['pending', 'confirmed', 'cancelled'])->default('pending');
               $table->enum('payment_status', ['unpaid', 'paid'])->default('unpaid');
               $table->boolean('cheked_in')->default(false);
               $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('bookings');
    }
};
