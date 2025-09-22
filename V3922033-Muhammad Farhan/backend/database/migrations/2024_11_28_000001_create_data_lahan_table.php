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
        Schema::create('data_lahan', function (Blueprint $table) {
            $table->bigIncrements('id_lahan');
            $table->string('nama_lahan');
            $table->double('luas_lahan');
            $table->date('tanggal_tanam');
            $table->string('koordinat');
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down()
    {
        Schema::dropIfExists('data_lahan');
    }
}; 