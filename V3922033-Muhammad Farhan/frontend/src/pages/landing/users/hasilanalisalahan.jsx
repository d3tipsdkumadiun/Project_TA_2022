import React, { useState, useEffect } from "react";
import { ChevronDown, Home, ChevronRight, Leaf, Droplets, Zap, Thermometer } from "lucide-react";
import { useParams, useNavigate, useLocation } from "react-router-dom";
import BottomNavigationSearchHighlighted from "../../../components/users-component/bottombar/bottombar-analisis";

function Hasilanalisalahan() {
  const { id } = useParams();
  const navigate = useNavigate();
  const [sensorData, setSensorData] = useState(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);
  const [targetYield, setTargetYield] = useState('medium');

  const [selectedFertilizers, setSelectedFertilizers] = useState({
    nitrogen: 'Urea',
    phosphorus: 'SP36',
    potassium: 'KCL',
    compound: 'Phonska'
  });

  const handleRecommendation = () => {
    navigate(`/hasilanalisaalat/${id}`, {
      state: {
        selectedFertilizers: selectedFertilizers
      }
    });
  };

  // Fetch data logic remains the same
  useEffect(() => {
    const fetchData = async () => {
      try {
        setLoading(true);
        const response = await fetch(`https://agrinutriiot.tifpsdku.com/api/data-sensor/${id}`);
        if (!response.ok) {
          throw new Error('Data not found');
        }
        const data = await response.json();
        setSensorData(data);
      } catch (err) {
        setError(err.message);
      } finally {
        setLoading(false);
      }
    };

    fetchData();
  }, [id]);

  // Handle fertilizer selection change
  const handleFertilizerChange = (type, value) => {
    setSelectedFertilizers(prev => ({
      ...prev,
      [type]: value
    }));
  };


  // Helper function remains the same
  const getNutrientStatus = (value, type) => {
    let status = 'Rendah';
    let position = '20%';

    switch(type) {
      case 'N': {
        // kg/ha, range 0-170
        const minN = 0, maxN = 170;
        position = `${Math.max(0, Math.min(100, ((value - minN) / (maxN - minN)) * 100))}%`;
        if (value > 150) { status = 'Sangat Tinggi'; }
        else if (value > 120) { status = 'Tinggi'; }
        else if (value > 90) { status = 'Sedang'; }
        else { status = 'Rendah'; }
        break;
      }
      case 'P': {
        // mg/100g, range 0-50
        const minP = 0, maxP = 50;
        position = `${Math.max(0, Math.min(100, ((value - minP) / (maxP - minP)) * 100))}%`;
        status = value > 40 ? 'Tinggi' : (value >= 20 ? 'Sedang' : 'Rendah');
        break;
      }
      case 'K': {
        // mg/100g, range 0-30
        const minK = 0, maxK = 30;
        position = `${Math.max(0, Math.min(100, ((value - minK) / (maxK - minK)) * 100))}%`;
        status = value > 20 ? 'Tinggi' : (value >= 10 ? 'Sedang' : 'Rendah');
        break;
      }
      case 'pH': {
        // pH, range 1-14
        const minPH = 1, maxPH = 14;
        position = `${Math.max(0, Math.min(100, ((value - minPH) / (maxPH - minPH)) * 100))}%`;
        if (value >= 8.5) { status = 'Sangat Alkalis'; }
        else if (value >= 7.5) { status = 'Alkalis'; }
        else if (value >= 6.5) { status = 'Netral'; }
        else if (value >= 5.5) { status = 'Agak Masam'; }
        else { status = 'Masam'; }
        break;
      }
      case 'humidity': {
        // %, range 0-100
        const minH = 0, maxH = 100;
        position = `${Math.max(0, Math.min(100, ((value - minH) / (maxH - minH)) * 100))}%`;
        if (value > 70) { status = 'Kelebihan'; }
        else if (value >= 50 && value <= 70) { status = 'Normal'; }
        else { status = 'Kekurangan'; }
        break;
      }
      case 'temperature': {
        // °C, range 10-40
        const minT = 10, maxT = 40;
        position = `${Math.max(0, Math.min(100, ((value - minT) / (maxT - minT)) * 100))}%`;
        if (value > 30) { status = 'Kelebihan'; }
        else if (value >= 24 && value <= 30) { status = 'Normal'; }
        else { status = 'Kekurangan'; }
        break;
      }
      case 'ec': {
        // dS/m, range 0-3
        const minEC = 0, maxEC = 3;
        position = `${Math.max(0, Math.min(100, ((value - minEC) / (maxEC - minEC)) * 100))}%`;
        if (value > 2.0) { status = 'Tinggi'; }
        else if (value >= 0.5 && value <= 2.0) { status = 'Normal'; }
        else { status = 'Rendah'; }
        break;
      }
    }

    return { status, position };
  };

  const getFertilizerRecommendation = (sensorData, targetYield = 'medium') => {
    // Konversi satuan
    const convertToMgPer100g = (mgPerKg) => mgPerKg * 0.1;
    const convertToKgPerHa = (mgPerKg) => mgPerKg * 2;

    // Analisis Nitrogen (N)
    const soilN = convertToKgPerHa(sensorData?.natrium || 0);
    const targetN = {
      high: 350,    // >8 t/ha
      medium: 300,  // 6-8 t/ha
      low: 250      // <6 t/ha
    };

    // Analisis Fosfor (P)
    const soilP = convertToMgPer100g(sensorData?.fosfor || 0);
    const targetP = {
      low: { threshold: 20, dose: 100 },    // SP-36
      medium: { threshold: 40, dose: 75 },
      high: { threshold: Infinity, dose: 50 }
    };

    // Analisis Kalium (K)
    const soilK = convertToMgPer100g(sensorData?.kalium || 0);
    let kStatus = '';
    if (soilK > 20) kStatus = 'Tinggi';
    else if (soilK >= 10) kStatus = 'Sedang';
    else kStatus = 'Rendah';

    // Otomatis: jika K rendah, pakai jerami
    const pakaiJerami = kStatus === 'Rendah';

    const targetK = {
      low: { 
        withoutStraw: { threshold: 10, dose: 100 },  // KCl
        withStraw: { threshold: 10, dose: 50 }
      },
      medium: { 
        withoutStraw: { threshold: 20, dose: 50 },
        withStraw: { threshold: 20, dose: 0 }
      },
      high: { 
        withoutStraw: { threshold: Infinity, dose: 50 },
        withStraw: { threshold: Infinity, dose: 0 }
      }
    };

    // Rekomendasi Nitrogen
    const nitrogenRecommendation = {
      soilValue: sensorData?.natrium || 0,
      convertedValue: soilN,
      status: soilN > 30 ? 'Sangat Tinggi' : 
              soilN > 20 ? 'Tinggi' : 
              soilN > 10 ? 'Sedang' : 'Rendah',
      target: targetN[targetYield],
      recommendation: soilN >= targetN[targetYield] ? 
        'Tidak perlu pupuk N tambahan' : 
        `Perlu pupuk N tambahan sebesar ${targetN[targetYield] - soilN} kg/ha`,
      urea: soilN >= targetN[targetYield] ? 0 : 
            Math.ceil((targetN[targetYield] - soilN) * (100/46)),
      npk: {
        dose: 375,
        nitrogen: 56.25
      }
    };

    // Rekomendasi Fosfor
    const phosphorusRecommendation = {
      soilValue: sensorData?.fosfor || 0,
      convertedValue: soilP,
      status: soilP > 40 ? 'Tinggi' : 
              soilP >= 20 ? 'Sedang' : 'Rendah',
      recommendation: `Dosis SP-36: ${targetP[soilP > 40 ? 'high' : 
                                          soilP >= 20 ? 'medium' : 'low'].dose} kg/ha`,
      dose: targetP[soilP > 40 ? 'high' : 
                    soilP >= 20 ? 'medium' : 'low'].dose
    };

    // Rekomendasi Kalium
    const potassiumRecommendation = {
      soilValue: sensorData?.kalium || 0,
      convertedValue: soilK,
      status: kStatus,
      recommendation: `Dosis KCl: ${targetK[soilK > 20 ? 'high' : 
                                          soilK >= 10 ? 'medium' : 'low']
                                          [pakaiJerami ? 'withStraw' : 'withoutStraw'].dose} kg/ha`,
      dose: targetK[soilK > 20 ? 'high' : 
                    soilK >= 10 ? 'medium' : 'low']
                    [pakaiJerami ? 'withStraw' : 'withoutStraw'].dose,
      strawRecommendation: kStatus === 'Rendah' ? 
        'Pengembalian jerami ke lahan sangat dianjurkan (minimal 2 ton/ha/musim)' : 
        'Pengembalian jerami ke lahan dianjurkan untuk memperbaiki kesuburan tanah'
    };

    return {
      nitrogen: nitrogenRecommendation,
      phosphorus: phosphorusRecommendation,
      potassium: potassiumRecommendation,
      generalNotes: [
        "Pastikan data sensor untuk Fosfor (P) dan Kalium (K) yang dimasukkan adalah dalam bentuk P2O5 dan K2O (mg/kg) hasil ekstraksi HCl 25% atau metode yang setara agar rekomendasi akurat.",
        "Jika sensor memberikan nilai P atau K elemental, lakukan konversi: P (mg/kg) x 2.29 = P2O5 (mg/kg); K (mg/kg) x 1.20 = K2O (mg/kg).",
        "Penggunaan pupuk organik minimal 2 ton/ha/musim sangat dianjurkan untuk semua kondisi.",
        "Pengembalian jerami ke lahan sangat dianjurkan untuk memperbaiki kesuburan tanah dan memasok unsur hara K dan Si."
      ]
    };
  };

  const fertilizerRecommendation = getFertilizerRecommendation(sensorData, targetYield);

  // Konversi nilai untuk tampilan sesuai buku
  const nValueConverted = (sensorData?.natrium || 0) * 1; // N: kg/ha
  const pValueConverted = (sensorData?.fosfor || 0) * 0.1; // P: mg/100g
  const kValueConverted = (sensorData?.kalium || 0) * 0.1; // K: mg/100g

  // Konversi EC dari µS/cm ke dS/m
  const ecValue = sensorData?.ec ? (sensorData.ec / 1000) : 0;
  const ecStatus = getNutrientStatus(ecValue, 'ec');

  // Cek login user
  useEffect(() => {
    const user = JSON.parse(localStorage.getItem('user'));
    if (!user) {
      window.location.href = '/login';
    }
  }, []);

  if (loading) {
    return (
      <div className="min-h-screen bg-gradient-to-b from-emerald-500 to-emerald-600 flex items-center justify-center">
        <div className="animate-spin rounded-full h-32 w-32 border-t-2 border-b-2 border-white"></div>
      </div>
    );
  }

  if (error) {
    return (
      <div className="min-h-screen bg-gradient-to-b from-emerald-500 to-emerald-600 flex items-center justify-center">
        <div className="bg-white/10 backdrop-blur-sm rounded-xl p-6 text-white">
          <div className="flex items-center gap-2">
            <svg className="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path strokeLinecap="round" strokeLinejoin="round" strokeWidth="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-3L13.732 4c-.77-1.333-2.694-1.333-3.464 0L3.34 16c-.77 1.333.192 3 1.732 3z" />
            </svg>
            <span>Error: {error}</span>
          </div>
        </div>
      </div>
    );
  }

  // Get status for each nutrient
  const nitrogenStatus = getNutrientStatus(sensorData?.natrium, 'N');
  const fosforStatus = getNutrientStatus(sensorData?.fosfor, 'P');
  const kaliumStatus = getNutrientStatus(sensorData?.kalium, 'K');
  const phStatus = getNutrientStatus(sensorData?.ph, 'pH');
  const humidityStatus = getNutrientStatus(sensorData?.moisture, 'humidity');
  const tempStatus = getNutrientStatus(sensorData?.suhu || sensorData?.temperature, 'temperature');

  // Komponen BarStatus untuk visualisasi status parameter
  const BarStatus = ({ value, status, position, colors, minLabel, maxLabel, satuan }) => (
    <div className="w-full">
      <div className="flex items-center gap-2 mb-1">
        <div className="flex-1 relative">
          <div className="flex w-full h-2 rounded-full overflow-hidden">
            {colors.map((color, idx) => (
              <div key={idx} className={color + ' flex-1'}></div>
            ))}
          </div>
          <div className="absolute top-0" style={{ left: position, transform: 'translate(-50%, -50%)' }}>
            <div className="w-3 h-3 bg-emerald-500 rounded-full border-2 border-white"></div>
          </div>
        </div>
        {satuan && <span className="text-xs text-gray-500 ml-2">{satuan}</span>}
      </div>
      <div className="flex justify-between text-xs text-gray-400 mb-1">
        <span>{minLabel}</span>
        <span>{maxLabel}</span>
      </div>
      <div className="text-right mt-1">
        <span className="text-sm font-medium text-emerald-600">{status}</span>
      </div>
    </div>
  );

  // Komponen CardParameter untuk konsistensi tampilan
  const CardParameter = ({ icon, title, value, satuan, barProps, status }) => (
    <div className="bg-emerald-50 p-4 rounded-xl flex flex-col min-w-[250px] max-w-xs shadow-sm mb-4">
      <div className="flex items-center gap-3 mb-2">
        <div className="w-10 h-10 bg-emerald-500 rounded-xl flex items-center justify-center shadow">
          {icon}
        </div>
        <div className="flex flex-col flex-1">
          <span className="text-sm font-medium text-gray-600 leading-tight">{title}</span>
          {satuan && <span className="text-xs text-gray-400">{satuan}</span>}
        </div>
        <span className="ml-auto text-lg font-bold text-gray-800">{value}</span>
      </div>
      <BarStatus {...barProps} />
    </div>
  );

  return (
    <div className="min-h-screen bg-gradient-to-b from-emerald-500 to-emerald-600">
      <div className="container mx-auto max-w-6xl px-4 py-6 pb-24">
        {/* Header Section */}
        <div className="mb-4">
          <div className="flex items-center gap-2 text-white mb-2">
            <Home className="w-4 h-4" />
            <ChevronRight className="w-4 h-4" />
            <span className="text-sm">Hasil Analisa</span>
          </div>
          <div className="flex items-center justify-between">
            <div className="flex items-center gap-3">
              <Leaf className="w-6 h-6 text-white" />
              <h1 className="text-xl font-bold text-white">Hasil Analisa Lahan</h1>
            </div>
            {sensorData?.location && (
              <div className="bg-white/10 backdrop-blur-sm px-4 py-2 rounded-xl">
                <span className="text-white/80 text-sm">{sensorData.location}</span>
              </div>
            )}
          </div>
        </div>

        {/* Main Content */}
        <div className="grid grid-cols-1 lg:grid-cols-2 gap-8">
          {/* Parameter Tanah Section */}
          <div className="bg-white/95 backdrop-blur-sm shadow-lg rounded-xl p-6 mb-8">
            <h2 className="text-lg font-bold text-gray-800 mb-6 flex items-center gap-2">
              <Thermometer className="w-5 h-5 text-emerald-500" />
              Parameter Tanah
            </h2>
            <div className="flex flex-col gap-4">
              <CardParameter
                icon={<span className="text-white text-xl font-bold">N</span>}
                title="Nitrogen"
                value={nValueConverted.toFixed(1)}
                satuan="kg/ha"
                barProps={{
                  value: nValueConverted,
                  status: nitrogenStatus.status,
                  position: nitrogenStatus.position,
                  colors: ["bg-red-400/50 rounded-l-full", "bg-yellow-300", "bg-emerald-500/50", "bg-amber-400/50 rounded-r-full"],
                  minLabel: "0",
                  maxLabel: ">170"
                }}
              />
              <CardParameter
                icon={<span className="text-white text-xl font-bold">P</span>}
                title="Fosfor"
                value={pValueConverted.toFixed(1)}
                satuan="mg/100g"
                barProps={{
                  value: pValueConverted,
                  status: getNutrientStatus(pValueConverted, 'P').status,
                  position: getNutrientStatus(pValueConverted, 'P').position,
                  colors: ["bg-red-400/50 rounded-l-full", "bg-emerald-500/50", "bg-amber-400/50 rounded-r-full"],
                  minLabel: "0",
                  maxLabel: ">40"
                }}
              />
              <CardParameter
                icon={<span className="text-white text-xl font-bold">K</span>}
                title="Kalium"
                value={kValueConverted.toFixed(1)}
                satuan="mg/100g"
                barProps={{
                  value: kValueConverted,
                  status: getNutrientStatus(kValueConverted, 'K').status,
                  position: getNutrientStatus(kValueConverted, 'K').position,
                  colors: ["bg-red-400/50 rounded-l-full", "bg-emerald-500/50", "bg-amber-400/50 rounded-r-full"],
                  minLabel: "0",
                  maxLabel: ">20"
                }}
              />
              <CardParameter
                icon={<span className="text-white text-xl font-bold">pH</span>}
                title="pH Tanah"
                value={sensorData?.ph?.toFixed(1)}
                barProps={{
                  value: sensorData?.ph,
                  status: phStatus.status,
                  position: phStatus.position,
                  colors: ["bg-yellow-300 rounded-l-full", "bg-yellow-400", "bg-emerald-400", "bg-emerald-500", "bg-purple-400", "bg-purple-900 rounded-r-full"],
                  minLabel: "1",
                  maxLabel: "14"
                }}
              />
              <CardParameter
                icon={<Droplets className="w-6 h-6 text-white" />}
                title="Kelembaban"
                value={sensorData?.moisture?.toFixed(1) + '%'}
                barProps={{
                  value: sensorData?.moisture,
                  status: humidityStatus.status,
                  position: humidityStatus.position,
                  colors: ["bg-red-400/50 rounded-l-full", "bg-emerald-500/50", "bg-amber-400/50 rounded-r-full"],
                  minLabel: "0",
                  maxLabel: "100"
                }}
              />
              <CardParameter
                icon={<Zap className="w-6 h-6 text-white" />}
                title="EC Level"
                value={ecValue.toFixed(2) + ' dS/m'}
                barProps={{
                  value: ecValue,
                  status: ecStatus.status,
                  position: ecStatus.position,
                  colors: ["bg-red-400/50 rounded-l-full", "bg-yellow-300", "bg-emerald-500", "bg-amber-400/50 rounded-r-full"],
                  minLabel: "0",
                  maxLabel: ">2"
                }}
                status={ecStatus.status}
              />
              <CardParameter
                icon={<Thermometer className="w-6 h-6 text-white" />}
                title="Suhu Tanah"
                value={(sensorData?.suhu || sensorData?.temperature)?.toFixed(1) + '°C'}
                barProps={{
                  value: sensorData?.suhu || sensorData?.temperature,
                  status: tempStatus.status,
                  position: tempStatus.position,
                  colors: ["bg-blue-300 rounded-l-full", "bg-emerald-500", "bg-red-400", "bg-amber-400 rounded-r-full"],
                  minLabel: "10",
                  maxLabel: "40"
                }}
              />
            </div>
          </div>

          {/* Rekomendasi Pupuk Section */}
          <div className="bg-white/95 backdrop-blur-sm shadow-lg rounded-xl p-6 mb-8">
            <h2 className="text-lg font-bold text-gray-800 mb-6">Rekomendasi Pupuk</h2>
            <div className="space-y-6">
              {/* Target Hasil Panen */}
              <div className="space-y-2">
                <label className="text-sm font-medium text-gray-600">Target Hasil Panen</label>
                <div className="relative">
                  <select 
                    value={targetYield}
                    onChange={(e) => setTargetYield(e.target.value)}
                    className="w-full p-3 bg-emerald-50 border-0 rounded-xl appearance-none focus:ring-2 focus:ring-emerald-500"
                  >
                    <option value="low">Rendah ({'<'} 6 ton/ha)</option>
                    <option value="medium">Sedang (6-8 ton/ha)</option>
                    <option value="high">Tinggi ({'>'} 8 ton/ha)</option>
                  </select>
                  <div className="absolute inset-y-0 right-0 flex items-center pr-3 pointer-events-none">
                    <ChevronDown className="h-5 w-5 text-gray-400" />
                  </div>
                </div>
              </div>

              {/* Nitrogen Selection */}
              <div className="space-y-2">
                <label className="text-sm font-medium text-gray-600">Pupuk Nitrogen (N)</label>
                <div className="relative">
                  <select 
                    value={selectedFertilizers.nitrogen}
                    onChange={(e) => handleFertilizerChange('nitrogen', e.target.value)}
                    className="w-full p-3 bg-emerald-50 border-0 rounded-xl appearance-none focus:ring-2 focus:ring-emerald-500"
                  >
                    <option value="Urea">Urea</option>
                    <option value="ZA">ZA</option>
                    <option value="NPK">NPK</option>
                  </select>
                  <div className="absolute inset-y-0 right-0 flex items-center pr-3 pointer-events-none">
                    <ChevronDown className="h-5 w-5 text-gray-400" />
                  </div>
                </div>
              </div>

              {/* Fosfor Selection */}
              <div className="space-y-2">
                <label className="text-sm font-medium text-gray-600">Pupuk Fosfor (P)</label>
                <div className="relative">
                  <select 
                    value={selectedFertilizers.phosphorus}
                    onChange={(e) => handleFertilizerChange('phosphorus', e.target.value)}
                    className="w-full p-3 bg-emerald-50 border-0 rounded-xl appearance-none focus:ring-2 focus:ring-emerald-500"
                  >
                    <option value="SP36">SP36</option>
                    <option value="TSP">TSP</option>
                    <option value="NPK">NPK</option>
                  </select>
                  <div className="absolute inset-y-0 right-0 flex items-center pr-3 pointer-events-none">
                    <ChevronDown className="h-5 w-5 text-gray-400" />
                  </div>
                </div>
              </div>

              {/* Kalium Selection */}
              <div className="space-y-2">
                <label className="text-sm font-medium text-gray-600">Pupuk Kalium (K)</label>
                <div className="relative">
                  <select 
                    value={selectedFertilizers.potassium}
                    onChange={(e) => handleFertilizerChange('potassium', e.target.value)}
                    className="w-full p-3 bg-emerald-50 border-0 rounded-xl appearance-none focus:ring-2 focus:ring-emerald-500"
                  >
                    <option value="KCL">KCL</option>
                    <option value="KNO3">KNO3</option>
                    <option value="NPK">NPK</option>
                  </select>
                  <div className="absolute inset-y-0 right-0 flex items-center pr-3 pointer-events-none">
                    <ChevronDown className="h-5 w-5 text-gray-400" />
                  </div>
                </div>
              </div>

              {/* Compound Selection */}
              <div className="space-y-2">
                <label className="text-sm font-medium text-gray-600">Pupuk Majemuk</label>
                <div className="relative">
                  <select 
                    value={selectedFertilizers.compound}
                    onChange={(e) => handleFertilizerChange('compound', e.target.value)}
                    className="w-full p-3 bg-emerald-50 border-0 rounded-xl appearance-none focus:ring-2 focus:ring-emerald-500"
                  >
                    <option value="Phonska">Phonska</option>
                    <option value="NPK Mutiara">NPK Mutiara</option>
                    <option value="NPK Kujang">NPK Kujang</option>
                  </select>
                  <div className="absolute inset-y-0 right-0 flex items-center pr-3 pointer-events-none">
                    <ChevronDown className="h-5 w-5 text-gray-400" />
                  </div>
                </div>
              </div>
            </div>

            {/* Action Button with margin bottom */}
            <button
              onClick={handleRecommendation}
              className="w-full mt-6 px-6 py-3 bg-emerald-500 text-white font-medium rounded-xl hover:bg-emerald-600 transition-all duration-300 shadow-sm hover:shadow focus:outline-none focus:ring-2 focus:ring-emerald-500 focus:ring-offset-2"
            >
              Lihat Rekomendasi Pemupukan
            </button>
          </div>
        </div>
      </div>

      {/* Bottom Navigation dengan background dan border */}
      <div className="fixed bottom-0 left-0 right-0 z-50 bg-white border-t border-gray-200">
        <BottomNavigationSearchHighlighted />
      </div>
    </div>
  );
}

export default Hasilanalisalahan;
