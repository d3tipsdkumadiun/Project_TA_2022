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
            $table->unsignedBigInteger('id_lahan')->after('id')->nullable();
            $table->foreign('id_lahan')->references('id_lahan')->on('data_lahan')->onDelete('set null');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down()
    {
        Schema::table('data_sensor', function (Blueprint $table) {
            $table->dropForeign(['id_lahan']);
            $table->dropColumn('id_lahan');
        });
    }
}; 