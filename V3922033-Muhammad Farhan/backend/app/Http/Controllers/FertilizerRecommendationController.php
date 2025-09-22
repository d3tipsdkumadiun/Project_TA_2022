<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\DatasensorModel; // Asumsikan model ini ada dan berfungsi

class FertilizerRecommendationController extends Controller
{
    /**
     * Konversi dari mg/kg (ppm) ke mg/100g.
     * Digunakan untuk P dan K.
     */
    private function convertToMgPer100g($mgPerKg)
    {
        return $mgPerKg * 0.1;
    }

    public function getRecommendation(Request $request, $id)
    {
        try {
            // Ambil data dari sensor
            $sensorData = DatasensorModel::findOrFail($id);

            // === Asumsi Penting untuk Data Sensor P dan K ===
            // $sensorData->fosfor HARUS dalam mg/kg P2O5 (ekstraksi HCl 25% atau setara)
            // $sensorData->kalium HARUS dalam mg/kg K2O (ekstraksi HCl 25% atau setara)
            // Jika sensor memberikan P elemental, konversi: P_mg_per_kg * 2.29 = P2O5_mg_per_kg
            // Jika sensor memberikan K elemental, konversi: K_mg_per_kg * 1.20 = K2O_mg_per_kg

            $soilP_mg_per_kg = $sensorData->fosfor; // Asumsi ini adalah P2O5 dalam mg/kg
            $soilK_mg_per_kg = $sensorData->kalium; // Asumsi ini adalah K2O dalam mg/kg
            
            $isStrawReturned = $request->input('is_straw_returned', false);

            // Konversi nilai P dan K tanah untuk analisis status
            $soilP_mg_per_100g = $this->convertToMgPer100g($soilP_mg_per_kg);
            $soilK_mg_per_100g = $this->convertToMgPer100g($soilK_mg_per_kg);

            // Variabel untuk menyimpan hasil rekomendasi
            $singleFertilizerRecommendations = [];
            $compoundFertilizerRecommendations = [];

            // === 1. REKOMENDASI PUPUK TUNGGAL (SATUAN) ===

            // ** Nitrogen (Urea) Tunggal - Berdasarkan Target Hasil **
            // Sumber: Dokumen PDF Tabel 1, halaman 5 (Dosis Urea belum memperhitungkan N dari NPK)
            $ureaDoseSingle_kg_per_ha = [
                'tinggi' => ['dose_kg_per_ha' => 350, 'yield_target_note' => 'Target Hasil: >8 t/ha'],
                'sedang' => ['dose_kg_per_ha' => 300, 'yield_target_note' => 'Target Hasil: 6-8 t/ha'],
                'rendah' => ['dose_kg_per_ha' => 250, 'yield_target_note' => 'Target Hasil: <6 t/ha']
            ];
            $singleFertilizerRecommendations['nitrogen_urea_by_yield_target'] = $ureaDoseSingle_kg_per_ha;

            // ** Fosfor (SP-36) Tunggal - Berdasarkan Status P Tanah **
            // Sumber: Dokumen PDF Tabel 4, halaman 8
            $pStatus = '';
            $sp36Dose_kg_per_ha = 0;
            if ($soilP_mg_per_100g > 40) {
                $pStatus = 'Tinggi';
                $sp36Dose_kg_per_ha = 50;
            } elseif ($soilP_mg_per_100g >= 20) {
                $pStatus = 'Sedang';
                $sp36Dose_kg_per_ha = 75;
            } else { // < 20
                $pStatus = 'Rendah';
                $sp36Dose_kg_per_ha = 100;
            }
            $singleFertilizerRecommendations['phosphorus_sp36'] = [
                'soil_P2O5_mg_per_kg_input' => $soilP_mg_per_kg,
                'soil_P2O5_mg_per_100g' => round($soilP_mg_per_100g, 2),
                'status' => $pStatus,
                'fertilizer_type' => 'SP-36',
                'dose_kg_per_ha' => $sp36Dose_kg_per_ha,
                'recommendation_text' => 'Dosis SP-36: ' . $sp36Dose_kg_per_ha . ' kg/ha.'
            ];

            // ** Kalium (KCl) Tunggal - Berdasarkan Status K Tanah dan Pengembalian Jerami **
            // Sumber: Dokumen PDF Tabel 5, halaman 9
            $kStatus = '';
            $kclDose_kg_per_ha = 0;
            $strawRecommendationText = 'Pengembalian jerami ke lahan sangat dianjurkan (minimal 2 ton/ha/musim, lihat dokumen hal. 11).';

            if ($soilK_mg_per_100g > 20) {
                $kStatus = 'Tinggi';
                $kclDose_kg_per_ha = $isStrawReturned ? 0 : 50;
            } elseif ($soilK_mg_per_100g >= 10) {
                $kStatus = 'Sedang';
                $kclDose_kg_per_ha = $isStrawReturned ? 0 : 50;
            } else { // < 10
                $kStatus = 'Rendah';
                $kclDose_kg_per_ha = $isStrawReturned ? 50 : 100;
            }
            
            if ($isStrawReturned) {
                $strawRecommendationText = 'Pengembalian jerami telah diperhitungkan dalam dosis KCl.';
                if ($kStatus !== 'Rendah' && $kclDose_kg_per_ha === 0) {
                     $strawRecommendationText .= ' Tidak perlu KCl jika jerami dikembalikan.';
                }
            } else {
                if ($kStatus === 'Rendah') {
                     $strawRecommendationText .= ' Jika jerami dikembalikan, dosis KCl dapat dikurangi menjadi 50 kg/ha.';
                } elseif ($kStatus === 'Sedang' || $kStatus === 'Tinggi') {
                     $strawRecommendationText .= ' Jika jerami dikembalikan, tidak perlu pupuk KCl.';
                }
            }
            $singleFertilizerRecommendations['potassium_kcl'] = [
                'soil_K2O_mg_per_kg_input' => $soilK_mg_per_kg,
                'soil_K2O_mg_per_100g' => round($soilK_mg_per_100g, 2),
                'status' => $kStatus,
                'is_straw_returned_input' => $isStrawReturned,
                'fertilizer_type' => 'KCl',
                'dose_kg_per_ha' => $kclDose_kg_per_ha,
                'recommendation_text' => 'Dosis KCl: ' . $kclDose_kg_per_ha . ' kg/ha.',
                'straw_recommendation' => $strawRecommendationText
            ];


            // === 2. REKOMENDASI PUPUK MAJEMUK (NPK 15-10-12 + Urea Tambahan) ===
            // Berdasarkan status P dan K tanah untuk dosis NPK, dan target hasil untuk Urea tambahan
            // Sumber: Dokumen PDF Tabel 8, halaman 10
            
            $npk151012BaseDose_kg_per_ha = 0;
            $supplementalUreaForCompound_by_yield_target = [];

            // Logika untuk menentukan dosis NPK 15-10-12 dari Tabel 8
            // Status P: $pStatus, Status K: $kStatus
            if ($pStatus === 'Rendah') {
                $npk151012BaseDose_kg_per_ha = 375;
                $supplementalUreaForCompound_by_yield_target = [
                    'rendah' => ['dose_kg_per_ha' => 125, 'yield_target_note' => 'Target Hasil: <6 t/ha'],
                    'sedang' => ['dose_kg_per_ha' => 175, 'yield_target_note' => 'Target Hasil: 6-8 t/ha'],
                    'tinggi' => ['dose_kg_per_ha' => 225, 'yield_target_note' => 'Target Hasil: >8 t/ha'],
                ];
            } elseif ($pStatus === 'Sedang') {
                $npk151012BaseDose_kg_per_ha = 300;
                $supplementalUreaForCompound_by_yield_target = [
                    'rendah' => ['dose_kg_per_ha' => 150, 'yield_target_note' => 'Target Hasil: <6 t/ha'],
                    'sedang' => ['dose_kg_per_ha' => 200, 'yield_target_note' => 'Target Hasil: 6-8 t/ha'],
                    'tinggi' => ['dose_kg_per_ha' => 250, 'yield_target_note' => 'Target Hasil: >8 t/ha'],
                ];
            } elseif ($pStatus === 'Tinggi') {
                $npk151012BaseDose_kg_per_ha = 250;
                $supplementalUreaForCompound_by_yield_target = [
                    'rendah' => ['dose_kg_per_ha' => 175, 'yield_target_note' => 'Target Hasil: <6 t/ha'],
                    'sedang' => ['dose_kg_per_ha' => 225, 'yield_target_note' => 'Target Hasil: 6-8 t/ha'],
                    'tinggi' => ['dose_kg_per_ha' => 275, 'yield_target_note' => 'Target Hasil: >8 t/ha'],
                ];
            }
            // Catatan: Tabel 8 di dokumen tidak membedakan dosis NPK berdasarkan status K jika P sudah ditentukan.
            // Semua status K (Rendah, Sedang, Tinggi) memiliki dosis NPK & Urea yang sama untuk status P yang diberikan.

            $compoundFertilizerRecommendations = [
                'based_on_P_status' => $pStatus,
                'based_on_K_status' => $kStatus, // Dicatat untuk informasi, meskipun tidak mengubah dosis NPK & Urea di Tabel 8
                'npk_15_10_12_base_dose_kg_per_ha' => $npk151012BaseDose_kg_per_ha,
                'n_from_npk_base_dose_kg_per_ha' => round($npk151012BaseDose_kg_per_ha * 0.15, 2),
                'p2O5_from_npk_base_dose_kg_per_ha' => round($npk151012BaseDose_kg_per_ha * 0.10, 2),
                'k2O_from_npk_base_dose_kg_per_ha' => round($npk151012BaseDose_kg_per_ha * 0.12, 2),
                'supplemental_urea_by_yield_target' => $supplementalUreaForCompound_by_yield_target,
                'note' => "Dosis NPK 15-10-12 dan Urea tambahan ini mengacu pada Tabel 8 (hal. 10) dokumen, dimana dosis NPK utama ditentukan oleh status P tanah."
            ];

            return response()->json([
                'success' => true,
                'message' => 'Rekomendasi pupuk berhasil dibuat.',
                'data' => [
                    'soil_conditions_input' => [
                        'ph' => $sensorData->ph,
                        'phosphorus_P2O5_mg_per_kg_input' => $soilP_mg_per_kg,
                        'potassium_K2O_mg_per_kg_input' => $soilK_mg_per_kg,
                        'ec_ms_cm' => $sensorData->ec,
                        'moisture_percent' => $sensorData->moisture,
                        'is_straw_returned_input' => $isStrawReturned
                    ],
                    'single_fertilizer_recommendation' => $singleFertilizerRecommendations,
                    'compound_fertilizer_npk151012_recommendation' => $compoundFertilizerRecommendations,
                    'general_notes' => [
                        'Catatan: Hasil ini didapat berdasarkan rekomendasi pupuk yang tercantum pada buku "Dosis Pupuk N, P, K untuk Tanaman Padi pada Lahan Sawah (per Kecamatan)" yang diterbitkan oleh Balai Perakitan dan Pengujian Tanah dan Pupuk, Badan Perakitan dan Modernisasi Pertanian. '
                    ]
                ]
            ]);

        } catch (\Illuminate\Database\Eloquent\ModelNotFoundException $e) {
            return response()->json([
                'success' => false,
                'message' => 'Data sensor tidak ditemukan untuk ID: ' . $id,
                'error' => $e->getMessage()
            ], 404);
        } catch (\Exception $e) {
            // Log::error('Error getting fertilizer recommendations: ' . $e->getMessage() . ' Stack: ' . $e->getTraceAsString());
            return response()->json([
                'success' => false,
                'message' => 'Terjadi kesalahan dalam membuat rekomendasi pupuk.',
                'error' => $e->getMessage()
            ], 500);
        }
    }
}