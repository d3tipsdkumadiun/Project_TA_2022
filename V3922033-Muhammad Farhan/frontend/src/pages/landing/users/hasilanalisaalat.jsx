import React, { useState, useEffect, useRef } from "react";
import "./css/bgui.css";
import { useParams, useLocation } from "react-router-dom";
import { Home, ChevronRight, AlertCircle, Leaf, Coins, Calendar } from "lucide-react";
import BottomNavigationSearchHighlighted from "../../../components/users-component/bottombar/bottombar-analisis";
import L from "leaflet";
import "leaflet/dist/leaflet.css";

const Hasilanalisaalat = () => {
  const { id } = useParams();
  const location = useLocation();
  const selectedFertilizers = location.state?.selectedFertilizers || {};
  const [sensorData, setSensorData] = useState(null);
  const [recommendationData, setRecommendationData] = useState(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);
  const [lahanList, setLahanList] = useState([]);
  const [lahanInfo, setLahanInfo] = useState(null);
  const mapRef = useRef(null);
  const mapInstance = useRef(null);
  const markerRef = useRef(null);
  const [hasLogged, setHasLogged] = useState(false);
  const [targetYield, setTargetYield] = useState('medium');
  const [fertilizerType, setFertilizerType] = useState('single');

  // Harga pupuk per kg
  const FERTILIZER_PRICES = {
    'Urea': 4000,
    'SP36': 3500,
    'KCL': 8000,
    'Phonska': 2300,
    'ZA': 3800,
    'TSP': 3600,
    'NPK': 4600,
    'NPK Mutiara': 4800,
    'NPK Kujang': 4400
  };

  useEffect(() => {
    // Ambil data lahan
    const fetchLahan = async () => {
      try {
        const token = localStorage.getItem('token');
        const response = await fetch("https://agrinutriiot.tifpsdku.com/api/data-lahan", {
          headers: {
            'Authorization': `Bearer ${token}`,
            'Content-Type': 'application/json'
          }
        });
        const data = await response.json();
        setLahanList(data);
      } catch (err) {
        // Tidak perlu error khusus
      }
    };
    fetchLahan();
  }, []);

  useEffect(() => {
    const fetchData = async () => {
      try {
        setLoading(true);
        // Fetch sensor data
        const sensorResponse = await fetch(`https://agrinutriiot.tifpsdku.com/api/data-sensor/${id}`);
        if (!sensorResponse.ok) throw new Error('Data tidak ditemukan');
        const sensorResult = await sensorResponse.json();
        setSensorData(sensorResult);

        // Fetch recommendation data
        const recomResponse = await fetch(`https://agrinutriiot.tifpsdku.com/api/fertilizer-recommendation/${id}`);
        if (!recomResponse.ok) throw new Error('Gagal mendapatkan rekomendasi');
        const recomResult = await recomResponse.json();
        setRecommendationData(recomResult.data);
      } catch (err) {
        console.error(err);
        setError(err.message);
      } finally {
        setLoading(false);
      }
    };

    fetchData();
  }, [id]);

  useEffect(() => {
    if (sensorData && lahanList.length > 0) {
      const lahan = lahanList.find(l => String(l.id_lahan) === String(sensorData.id_lahan));
      setLahanInfo(lahan);
    }
  }, [sensorData, lahanList]);

  // Tambahkan log untuk melihat isi recommendationData hanya sekali
  useEffect(() => {
    if (recommendationData && !hasLogged) {
      console.log('recommendationData:', recommendationData);
      setHasLogged(true);
    }
  }, [recommendationData, hasLogged]);

  useEffect(() => {
    if (lahanInfo && lahanInfo.koordinat && mapRef.current) {
      if (mapInstance.current) {
        mapInstance.current.remove();
        mapInstance.current = null;
      }
      const [lat, lng] = lahanInfo.koordinat.split(",").map(Number);
      const map = L.map(mapRef.current).setView([lat, lng], 15);
      L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
        attribution: '&copy; <a href="https://www.openstreetmap.org/copyright">OpenStreetMap</a> contributors'
      }).addTo(map);
      const marker = L.marker([lat, lng]).addTo(map);
      mapInstance.current = map;
      markerRef.current = marker;
    }
  }, [lahanInfo]);

  const getSelectedFertilizerData = () => {
    if (!recommendationData?.recommendations?.fertilizers) return [];

    const fertilizerData = [];
    const fertilizers = recommendationData.recommendations.fertilizers;

    // Nitrogen fertilizer
    if (selectedFertilizers.nitrogen) {
      const amount = fertilizers[selectedFertilizers.nitrogen.toLowerCase()]?.amount || 0;
      fertilizerData.push({
        name: selectedFertilizers.nitrogen,
        amount: amount,
        price: amount * FERTILIZER_PRICES[selectedFertilizers.nitrogen]
      });
    }

    // Phosphorus fertilizer
    if (selectedFertilizers.phosphorus) {
      const amount = fertilizers[selectedFertilizers.phosphorus.toLowerCase()]?.amount || 0;
      fertilizerData.push({
        name: selectedFertilizers.phosphorus,
        amount: amount,
        price: amount * FERTILIZER_PRICES[selectedFertilizers.phosphorus]
      });
    }

    // Potassium fertilizer
    if (selectedFertilizers.potassium) {
      const amount = fertilizers[selectedFertilizers.potassium.toLowerCase()]?.amount || 0;
      fertilizerData.push({
        name: selectedFertilizers.potassium,
        amount: amount,
        price: amount * FERTILIZER_PRICES[selectedFertilizers.potassium]
      });
    }

    // Compound fertilizer
    if (selectedFertilizers.compound) {
      const amount = fertilizers[selectedFertilizers.compound.toLowerCase()]?.amount || 0;
      fertilizerData.push({
        name: selectedFertilizers.compound,
        amount: amount,
        price: amount * FERTILIZER_PRICES[selectedFertilizers.compound]
      });
    }

    return fertilizerData;
  };

  // Cek login user
  React.useEffect(() => {
    const user = JSON.parse(localStorage.getItem('user'));
    if (!user) {
      window.location.href = '/login';
    }
  }, []);

  if (loading || !recommendationData || !lahanInfo) {
    return (
      <div className="min-h-screen bg-gradient-to-b from-emerald-500 to-emerald-600 flex items-center justify-center">
        <div className="animate-spin rounded-full h-32 w-32 border-t-2 border-b-2 border-white"></div>
      </div>
    );
  }

  const formatCurrency = (amount) => {
    return new Intl.NumberFormat('id-ID', {
      style: 'currency',
      currency: 'IDR'
    }).format(amount).replace(/\,00$/, '');
  };

  const currentDate = new Date();
  const formattedDate = new Intl.DateTimeFormat('id-ID', {
    weekday: 'long',
    day: 'numeric',
    month: 'long',
    year: 'numeric'
  }).format(currentDate);

  const monthAbbr = new Intl.DateTimeFormat('id-ID', { month: 'short' }).format(currentDate);
  const day = currentDate.getDate();

  // Hitung umur tanaman dari tanggal_tanam
  let umurTanaman = "-";
  if (lahanInfo && lahanInfo.tanggal_tanam) {
    const tglTanam = new Date(lahanInfo.tanggal_tanam);
    const now = new Date();
    const diffTime = now - tglTanam;
    const diffDays = Math.floor(diffTime / (1000 * 60 * 60 * 24));
    umurTanaman = diffDays >= 0 ? diffDays + ' hari' : '-';
  }

  // Ambil data rekomendasi sesuai target hasil panen
  const defaultUrea = { rendah: 250, sedang: 300, tinggi: 350 };
  const safeNumber = (val) => (typeof val === 'number' && !isNaN(val) ? val : 0);
  const dosisUreaRaw = recommendationData?.single_fertilizer_recommendation?.nitrogen_urea_by_yield_target?.[targetYield]?.dose_kg_per_ha;
  const dosisUreaSafe = safeNumber(dosisUreaRaw) || safeNumber(defaultUrea[targetYield]);
  const dosisSP36 = recommendationData?.single_fertilizer_recommendation?.phosphorus_sp36?.dose_kg_per_ha || 0;
  const dosisKCL = recommendationData?.single_fertilizer_recommendation?.potassium_kcl?.dose_kg_per_ha || 0;
  const luasLahan = parseFloat(lahanInfo?.luas_lahan) || 1;

  const dosisSP36Safe = safeNumber(dosisSP36);
  const dosisKCLSafe = safeNumber(dosisKCL);
  const hargaUrea = dosisUreaSafe * FERTILIZER_PRICES['Urea'] * luasLahan;
  const hargaSP36 = dosisSP36Safe * FERTILIZER_PRICES['SP36'] * luasLahan;
  const hargaKCL = dosisKCLSafe * FERTILIZER_PRICES['KCL'] * luasLahan;

  return (
    <div className="min-h-screen bg-gradient-to-b from-emerald-500 to-emerald-600 pb-20">
      <div className="container mx-auto px-4 py-8">
        {/* Header Section */}
        <div className="mb-6">
          <div className="flex items-center gap-2 text-white mb-2">
            <Home className="w-4 h-4" />
            <ChevronRight className="w-4 h-4" />
            <span className="text-sm">Hasil Analisis Alat</span>
          </div>
          <h1 className="text-2xl font-bold text-white">Hasil Analisis Alat</h1>
        </div>

        {error && (
          <div className="mb-6 bg-red-500/20 border border-red-500/30 rounded-xl p-4">
            <div className="flex items-center gap-2 text-red-200">
              <AlertCircle className="h-5 w-5" />
              <p>{error}</p>
            </div>
          </div>
        )}

        {/* Main Content */}
        <div className="grid grid-cols-1 lg:grid-cols-2 gap-6">
          {/* Informasi Lahan Card */}
          <div className="bg-white/95 backdrop-blur-sm shadow-lg rounded-xl p-8">
            <div className="flex items-center gap-3 mb-8">
              <Leaf className="w-6 h-6 text-emerald-500" />
              <h2 className="text-xl font-bold text-gray-800">Informasi Lahan</h2>
            </div>
            
            <div className="space-y-6">
              <div className="flex flex-col space-y-1">
                <span className="text-gray-600 text-base">Nama Lahan</span>
                <span className="font-medium text-gray-800 text-lg">{lahanInfo?.nama_lahan || '-'}</span>
              </div>
              <div className="flex flex-col space-y-1">
                <span className="text-gray-600 text-base">Tanaman</span>
                <span className="font-medium text-gray-800 text-lg">Padi</span>
              </div>
              <div className="flex flex-col space-y-1">
                <span className="text-gray-600 text-base">Luas Lahan</span>
                <span className="font-medium text-gray-800 text-lg">{lahanInfo?.luas_lahan || '0'} Ha</span>
              </div>
              <div className="flex flex-col space-y-1">
                <span className="text-gray-600 text-base">Tanggal Pengecekan</span>
                <span className="font-medium text-gray-800 text-lg">{formattedDate}</span>
              </div>
              <div className="flex flex-col space-y-1">
                <span className="text-gray-600 text-base">Umur Tanaman</span>
                <span className="font-medium text-gray-800 text-lg">{umurTanaman}</span>
              </div>
              <div className="flex flex-col space-y-1">
                <span className="text-gray-600 text-base">Lokasi</span>
                {lahanInfo?.koordinat ? (
                  <div ref={mapRef} className="h-48 w-full rounded-xl overflow-hidden border border-emerald-200" />
                ) : (
                  <span className="font-medium text-gray-800 text-lg">-</span>
                )}
              </div>
            </div>
          </div>

          {/* Rekomendasi Pupuk Card */}
          <div className="bg-white/95 backdrop-blur-sm shadow-lg rounded-xl p-6">
            <div className="flex items-center gap-3 mb-6">
              <Coins className="w-6 h-6 text-emerald-500" />
              <h2 className="text-xl font-bold text-gray-800">Rekomendasi Pupuk</h2>
            </div>

            {/* Catatan Umum */}
            {recommendationData?.general_notes && (
              <div className="mb-6 bg-emerald-50 rounded-xl p-4 border border-emerald-200">
                <h3 className="text-emerald-700 font-semibold mb-2">Catatan Penting:</h3>
                <ul className="space-y-2">
                  {recommendationData.general_notes.map((note, index) => (
                    <li key={index} className="text-sm text-gray-700 flex items-start gap-2">
                      <span className="text-emerald-500">•</span>
                      <span>{note}</span>
                    </li>
                  ))}
                </ul>
              </div>
            )}

            {/* Dropdown Jenis Pupuk */}
            <div className="mb-4 flex flex-col md:flex-row md:items-center md:gap-4">
              <label className="block text-sm font-medium text-gray-700 mb-1 md:mb-0">Jenis Pupuk</label>
              <select
                value={fertilizerType}
                onChange={e => setFertilizerType(e.target.value)}
                className="w-full md:w-60 p-2 border border-emerald-200 rounded-lg focus:ring-emerald-500 focus:border-emerald-500 bg-emerald-50 text-emerald-700 font-semibold"
              >
                <option value="single">Pupuk Tunggal</option>
                <option value="compound">Pupuk Majemuk (NPK 15-10-12)</option>
              </select>
            </div>

            {/* Dropdown Target Hasil Panen */}
            <div className="mb-4 flex flex-col md:flex-row md:items-center md:gap-4">
              <label className="block text-sm font-medium text-gray-700 mb-1 md:mb-0">Target Hasil Panen</label>
              <select
                value={targetYield}
                onChange={e => setTargetYield(e.target.value)}
                className="w-full md:w-60 p-2 border border-emerald-200 rounded-lg focus:ring-emerald-500 focus:border-emerald-500 bg-emerald-50 text-emerald-700 font-semibold"
              >
                <option value="rendah">Rendah (&lt; 6 ton/ha)</option>
                <option value="sedang">Sedang (6-8 ton/ha)</option>
                <option value="tinggi">Tinggi (&gt; 8 ton/ha)</option>
              </select>
            </div>

            {/* Pemupukan HST */}
            {fertilizerType === 'single' ? (
              <>
                <div className="mb-6">
                  <div className="flex items-center gap-4 mb-4">
                    <div className="w-14 h-14 bg-emerald-100 rounded-xl flex flex-col justify-center items-center">
                      <Calendar className="w-6 h-6 text-emerald-500 mb-1" />
                      <span className="text-emerald-500 text-sm font-medium">HST 10</span>
                    </div>
                    <h3 className="text-lg font-semibold text-gray-800">Pemupukan Dasar</h3>
                  </div>
                  <div className="bg-white rounded-xl shadow border border-emerald-100 p-4">
                    <div className="grid grid-cols-3 text-xs md:text-sm font-semibold text-emerald-700 mb-3 border-b border-emerald-100 pb-2">
                      <span>Nama Pupuk</span>
                      <span className="text-center">Jumlah</span>
                      <span className="text-center">Harga</span>
                    </div>
                    <div className="divide-y divide-emerald-50">
                      <div className="grid grid-cols-3 text-xs md:text-sm py-2 items-center">
                        <span className="text-gray-800 font-medium">Urea</span>
                        <span className="text-center text-gray-700">{dosisUreaSafe} Kg</span>
                        <span className="text-center text-emerald-600 font-semibold">{formatCurrency(dosisUreaSafe * FERTILIZER_PRICES['Urea'] * luasLahan)}</span>
                      </div>
                      <div className="grid grid-cols-3 text-xs md:text-sm py-2 items-center">
                        <span className="text-gray-800 font-medium">SP-36</span>
                        <span className="text-center text-gray-700">{dosisSP36Safe} Kg</span>
                        <span className="text-center text-emerald-600 font-semibold">{formatCurrency(hargaSP36)}</span>
                      </div>
                      <div className="grid grid-cols-3 text-xs md:text-sm py-2 items-center">
                        <span className="text-gray-800 font-medium">KCl</span>
                        <span className="text-center text-gray-700">{dosisKCLSafe} Kg</span>
                        <span className="text-center text-emerald-600 font-semibold">{formatCurrency(hargaKCL)}</span>
                      </div>
                    </div>
                  </div>
                </div>
                {/* Rekomendasi Jerami dari potassium_kcl */}
                {recommendationData?.single_fertilizer_recommendation?.potassium_kcl?.straw_recommendation && (
                  <div className="mt-6">
                    <div className="flex items-center gap-4 mb-4">
                      <div className="w-14 h-14 bg-emerald-100 rounded-xl flex flex-col justify-center items-center shadow">
                        <Leaf className="w-6 h-6 text-emerald-500 mb-0" />
                      </div>
                      <h3 className="text-lg font-bold text-gray-800">Pupuk Tambahan</h3>
                    </div>
                    <div className="bg-white rounded-xl p-6 shadow flex flex-col items-start">
                      <div className="flex items-center gap-2 mb-2">
                        <AlertCircle className="w-5 h-5 text-emerald-500" />
                        <h4 className="text-base font-bold text-gray-800">Rekomendasi Pengelolaan Jerami</h4>
                      </div>
                      <div className="text-sm text-emerald-700 font-medium leading-relaxed">
                        {recommendationData.single_fertilizer_recommendation.potassium_kcl.straw_recommendation}
                      </div>
                    </div>
                  </div>
                )}
              </>
            ) : (
              <div className="mb-6">
                <div className="flex items-center gap-4 mb-4">
                  <div className="w-14 h-14 bg-emerald-100 rounded-xl flex flex-col justify-center items-center">
                    <Calendar className="w-6 h-6 text-emerald-500 mb-1" />
                    <span className="text-emerald-500 text-sm font-medium">HST 10</span>
                  </div>
                  <h3 className="text-lg font-semibold text-gray-800">Pemupukan Dasar (NPK 15-10-12)</h3>
                </div>
                <div className="bg-white rounded-xl shadow border border-emerald-100 p-4">
                  <div className="grid grid-cols-3 text-xs md:text-sm font-semibold text-emerald-700 mb-3 border-b border-emerald-100 pb-2">
                    <span>Nama Pupuk</span>
                    <span className="text-center">Jumlah</span>
                    <span className="text-center">Harga</span>
                  </div>
                  <div className="divide-y divide-emerald-50">
                    <div className="grid grid-cols-3 text-xs md:text-sm py-2 items-center">
                      <span className="text-gray-800 font-medium">NPK 15-10-12</span>
                      <span className="text-center text-gray-700">{recommendationData?.compound_fertilizer_npk151012_recommendation?.npk_15_10_12_base_dose_kg_per_ha || 0} Kg</span>
                      <span className="text-center text-emerald-600 font-semibold">{formatCurrency((recommendationData?.compound_fertilizer_npk151012_recommendation?.npk_15_10_12_base_dose_kg_per_ha || 0) * FERTILIZER_PRICES['NPK'] * luasLahan)}</span>
                    </div>
                    <div className="grid grid-cols-3 text-xs md:text-sm py-2 items-center">
                      <span className="text-gray-800 font-medium">Urea Tambahan</span>
                      <span className="text-center text-gray-700">{recommendationData?.compound_fertilizer_npk151012_recommendation?.supplemental_urea_by_yield_target?.[targetYield]?.dose_kg_per_ha || 0} Kg</span>
                      <span className="text-center text-emerald-600 font-semibold">{formatCurrency((recommendationData?.compound_fertilizer_npk151012_recommendation?.supplemental_urea_by_yield_target?.[targetYield]?.dose_kg_per_ha || 0) * FERTILIZER_PRICES['Urea'] * luasLahan)}</span>
                    </div>
                  </div>
                </div>
              </div>
            )}

            {/* Rekomendasi Jerami */}
            {recommendationData?.potassium?.strawRecommendation && (
              <div className="mb-6 bg-amber-50 rounded-xl p-4 border border-amber-200">
                <div className="flex items-start gap-3">
                  <AlertCircle className="w-5 h-5 text-amber-500 mt-0.5" />
                  <div>
                    <h4 className="text-amber-700 font-semibold mb-1">Rekomendasi Pengelolaan Jerami</h4>
                    <p className="text-sm text-amber-800">{recommendationData.potassium.strawRecommendation}</p>
                  </div>
                </div>
              </div>
            )}

            {/* Pupuk Tambahan */}
            {recommendationData?.recommendations?.additional_fertilizer && (
              <div className="mt-6">
                <div className="flex items-center gap-4 mb-4">
                  <div className="w-14 h-14 bg-emerald-100 rounded-xl flex flex-col justify-center items-center">
                    <Calendar className="w-6 h-6 text-emerald-500 mb-1" />
                    <span className="text-emerald-500 text-sm font-medium">HST 20</span>
                  </div>
                  <h3 className="text-lg text-gray-800 font-normal">Pupuk Tambahan</h3>
                </div>
                <div className="bg-emerald-50 rounded-xl p-6 text-center">
                  <h4 className="text-gray-800 font-medium mb-3">
                    {recommendationData.recommendations.additional_fertilizer.name}
                  </h4>
                  <div className="text-2xl font-bold text-emerald-600">
                    {recommendationData.recommendations.additional_fertilizer.amount} Kg/ha
                  </div>
                </div>
              </div>
            )}
          </div>
        </div>
      </div>

      {/* Bottom Navigation */}
      <div className="fixed bottom-0 left-0 right-0 z-50">
        <BottomNavigationSearchHighlighted />
      </div>
    </div>
  );
};

export default Hasilanalisaalat;

