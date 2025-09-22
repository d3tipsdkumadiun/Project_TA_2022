<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up()
    {
        Schema::table('data_sensor', function (Blueprint $table) {
            $table->dropColumn(['nama_lahan', 'luas_lahan', 'location']);
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down()
    {
        Schema::table('data_sensor', function (Blueprint $table) {
            $table->string('nama_lahan')->nullable();
            $table->float('luas_lahan')->nullable();
            $table->string('location')->nullable();
        });
    }
}; 