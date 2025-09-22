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
        Schema::table('data_sensor', function (Blueprint $table) {
            // Menambahkan kolom baru
            $table->float('ec')->after('natrium');             // Electrical Conductivity tanah
            $table->string('nama_lahan')->after('ec');         // Nama lahan pertanian
            $table->float('luas_lahan')->after('nama_lahan');  // Luas lahan dalam hektar
            $table->string('location')->after('luas_lahan');   // Lokasi lahan
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('data_sensor', function (Blueprint $table) {
            // Menghapus kolom jika migrasi di-rollback
            $table->dropColumn(['ec', 'nama_lahan', 'luas_lahan', 'location']);
        });
    }
}; 