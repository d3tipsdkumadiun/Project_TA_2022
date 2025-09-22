import React, { useState, useEffect, useRef } from "react";
import { AlertCircle, Home, ChevronRight, Thermometer, Droplet, Leaf, Zap, Sun, Wind } from "lucide-react";
import BottomNavigationSearchHighlighted from "../../../components/users-component/bottombar/bottombar-analisis";
import { useNavigate } from "react-router-dom";
import L from "leaflet";
import "leaflet/dist/leaflet.css";

const AnalisisAlat = () => {
  const [sensorData, setSensorData] = useState(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);
  const [isSubmitting, setIsSubmitting] = useState(false);
  const [formData, setFormData] = useState({
    nama_lahan: "",
    luas_lahan: "",
    location: "",
  });
  const [lahanList, setLahanList] = useState([]);
  const [selectedLahanId, setSelectedLahanId] = useState("");
  const mapRef = useRef(null);
  const mapInstance = useRef(null);
  const markerRef = useRef(null);
  const [alatList, setAlatList] = useState([]);
  const [alatUser, setAlatUser] = useState(null);

  const navigate = useNavigate();

  useEffect(() => {
    const fetchData = async () => {
      try {
        setLoading(true);
        if (!alatUser) return; // Tunggu alatUser siap
        const response = await fetch(alatUser.link_thinger, {
          method: "GET",
          headers: {
            Authorization: `Bearer ${alatUser.token_thinger}`,
            Accept: "application/json",
          },
        });
        if (!response.ok) {
          throw new Error(`HTTP error! status: ${response.status}`);
        }
        const data = await response.json();
        setSensorData(data);
      } catch (err) {
        console.error("Error fetching data:", err);
        setError("Gagal mengambil data sensor. Silakan coba lagi nanti.");
      } finally {
        setLoading(false);
      }
    };
    fetchData();
    const interval = setInterval(fetchData, 15000);
    return () => clearInterval(interval);
  }, [alatUser]);

  useEffect(() => {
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
      } catch (err) {}
    };
    fetchLahan();
  }, []);

  useEffect(() => {
    if (!selectedLahanId) return;
    const lahan = lahanList.find(l => String(l.id_lahan) === String(selectedLahanId));
    if (lahan) {
      setFormData({
        nama_lahan: lahan.nama_lahan,
        luas_lahan: lahan.luas_lahan,
        location: lahan.koordinat,
      });
      if (lahan.koordinat && mapInstance.current && markerRef.current) {
        const [lat, lng] = lahan.koordinat.split(",").map(Number);
        mapInstance.current.setView([lat, lng], 15);
        markerRef.current.setLatLng([lat, lng]);
      }
    }
  }, [selectedLahanId, lahanList]);

  useEffect(() => {
    if (!mapRef.current) return;
    if (!selectedLahanId) return;
    if (mapInstance.current) return;
    const lahan = lahanList.find(l => String(l.id_lahan) === String(selectedLahanId));
    if (!lahan || !lahan.koordinat) return;
    const [lat, lng] = lahan.koordinat.split(",").map(Number);
    const map = L.map(mapRef.current).setView([lat, lng], 15);
    L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
      attribution: '&copy; <a href="https://www.openstreetmap.org/copyright">OpenStreetMap</a> contributors'
    }).addTo(map);
    const marker = L.marker([lat, lng]).addTo(map);
    mapInstance.current = map;
    markerRef.current = marker;
  }, [selectedLahanId, lahanList]);

  useEffect(() => {
    const fetchAlat = async () => {
      try {
        const user = JSON.parse(localStorage.getItem('user'));
        const idAlatUser = user?.id_alat;
        if (!idAlatUser) {
          setError('ID alat tidak ditemukan pada user.');
          return;
        }
        // Fetch detail alat sesuai id user
        const response = await fetch(`https://agrinutriiot.tifpsdku.com/api/data-alat/show/${idAlatUser}`);
        if (!response.ok) throw new Error('Gagal mengambil data alat');
        const data = await response.json();
        setAlatList([data]); // Simpan dalam array agar kompatibel jika dipakai di tempat lain
        setAlatUser(data);
        console.log('Data alat dari backend:', data);
      } catch (err) {
        console.error('Gagal mengambil data alat:', err);
        setError('Gagal mengambil data alat.');
      }
    };
    fetchAlat();
  }, []);

  const handleFormChange = (e) => {
    const { name, value } = e.target;
    setFormData((prev) => ({ ...prev, [name]: value }));
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    setIsSubmitting(true);
    setError(null);

    const submitData = {
      ...formData,
      id_lahan: selectedLahanId,
      ph: sensorData?.ph || 0,
      ec: sensorData?.ec || 0,
      fosfor: sensorData?.p || 0,
      kalium: sensorData?.k || 0,
      moisture: sensorData?.moisture || 0,
      suhu: sensorData?.temperature || 0,
      natrium: sensorData?.n || 0,
      luas_lahan: parseFloat(formData.luas_lahan) || 0,
      koordinat: formData.location || "",
      nama_lahan: formData.nama_lahan || "",
    };

    if (!selectedLahanId) {
      setError("Silakan pilih lahan terlebih dahulu");
      setIsSubmitting(false);
      return;
    }

    if (!sensorData) {
      setError("Data sensor belum tersedia");
      setIsSubmitting(false);
      return;
    }

    try {
      console.log('Data yang akan dikirim:', submitData);
      const response = await fetch("https://agrinutriiot.tifpsdku.com/api/data-sensor", {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
        },
        body: JSON.stringify(submitData),
      });

      if (!response.ok) {
        const errorData = await response.json();
        console.error('Error response:', errorData);
        throw new Error(errorData.message || "Gagal mengirim data");
      }

      const responseData = await response.json();
      console.log('Response data:', responseData);
      
      if (responseData.data && responseData.data.id) {
        navigate(`/hasilanalisalahan/${responseData.data.id}`);
      } else {
        throw new Error("Tidak ada ID yang diterima dari server");
      }

    } catch (err) {
      console.error("Error submitting data:", err);
      setError(err.message || "Gagal mengirim data. Silakan coba lagi.");
    } finally {
      setIsSubmitting(false);
    }
  };

  const SensorCard = ({ title, value, unit = "", icon: Icon, color = "emerald" }) => (
    <div className="bg-white rounded-xl p-4 shadow-sm hover:shadow-md transition-all duration-300">
      <div className="flex items-center justify-between">
        <div className="flex items-center gap-3">
          <Icon className={`w-5 h-5 text-${color}-500`} />
          <h3 className="text-sm font-medium text-gray-700">{title}</h3>
        </div>
        <p className="text-xl font-bold text-gray-800">
          {value === undefined || value === null ? "-" : typeof value === "number" ? value.toFixed(2) : value} {unit}
        </p>
      </div>
    </div>
  );

  const resultData = [
    { title: "pH Tanah", value: sensorData?.ph, unit: "", icon: Leaf, color: "emerald" },
    { title: "Kelembaban", value: sensorData?.moisture, unit: "%", icon: Droplet, color: "blue" },
    { title: "EC Tanah", value: sensorData?.ec, unit: "mS/cm", icon: Zap, color: "yellow" },
    { title: "Suhu", value: sensorData?.temperature, unit: "°C", icon: Thermometer, color: "red" },
    { title: "Natrium (N)", value: sensorData?.n, unit: "mg/kg", icon: Sun, color: "orange" },
    { title: "Fosfor (P)", value: sensorData?.p, unit: "mg/kg", icon: Wind, color: "purple" },
    { title: "Kalium (K)", value: sensorData?.k, unit: "mg/kg", icon: Leaf, color: "green" },
  ];

  // Hitung umur tanaman dari tanggal_tanam
  const selectedLahan = lahanList.find(l => String(l.id_lahan) === String(selectedLahanId));
  let umurTanaman = '';
  if (selectedLahan && selectedLahan.tanggal_tanam) {
    const tglTanam = new Date(selectedLahan.tanggal_tanam);
    const now = new Date();
    const diffTime = now - tglTanam;
    const diffDays = Math.floor(diffTime / (1000 * 60 * 60 * 24));
    umurTanaman = diffDays >= 0 ? diffDays + ' hari' : '-';
  }

  // Cek login user
  React.useEffect(() => {
    const user = JSON.parse(localStorage.getItem('user'));
    if (!user) {
      window.location.href = '/login';
    }
  }, []);

  return (
    <div className="min-h-screen bg-gradient-to-b from-emerald-500 to-emerald-600 pb-16">
      <div className="container mx-auto px-4 py-8">
        {/* Header Section */}
        <div className="mb-6">
          <div className="flex items-center gap-2 text-white mb-2">
            <Home className="w-4 h-4" />
            <ChevronRight className="w-4 h-4" />
            <span className="text-sm">Analisis Alat</span>
          </div>
          <h1 className="text-2xl font-bold text-white">Analisis Alat</h1>
        </div>

        {/* Status Section */}
        <div className="bg-white/10 backdrop-blur-sm rounded-xl p-4 mb-6">
          <div className="flex items-center gap-3">
            <div className={`w-3 h-3 rounded-full ${
              loading 
                ? "bg-yellow-400 animate-pulse" 
                : error 
                ? "bg-red-500" 
                : "bg-emerald-400"
            }`}></div>
            <div className="flex items-center gap-2">
              <span className="text-white/90 text-sm">
                Status Perangkat:
              </span>
              <span className={`font-medium ${
                loading 
                  ? "text-yellow-300" 
                  : error 
                  ? "text-red-300" 
                  : "text-emerald-300"
              }`}>
                {loading ? "Memperbarui..." : error ? "Offline" : "Online"}
              </span>
            </div>
          </div>
          {error && (
            <div className="mt-3 px-3 py-2 bg-red-500/20 border border-red-500/30 rounded-lg">
              <div className="flex items-center gap-2">
                <AlertCircle className="h-4 w-4 text-red-300" />
                <p className="text-sm text-red-200">{error}</p>
              </div>
            </div>
          )}
        </div>

        {/* Sensor Data Grid */}
        <div className="grid grid-cols-1 gap-3 mb-8">
          {resultData.map((item, index) => (
            <SensorCard
              key={index}
              title={item.title}
              value={item.value}
              unit={item.unit}
              icon={item.icon}
              color={item.color}
            />
          ))}
        </div>

        {/* Form Section */}
        <div className="bg-white rounded-xl shadow-lg p-6">
          <h2 className="text-xl font-bold text-gray-800 mb-6">Input Data Lahan</h2>
          <form onSubmit={handleSubmit} className="space-y-6">
            <div className="grid grid-cols-1 md:grid-cols-2 gap-6">
              <div>
                <label className="block text-sm font-medium text-gray-700 mb-2">Pilih Lahan</label>
                <select
                  className="w-full p-3 border border-gray-300 rounded-xl"
                  value={selectedLahanId}
                  onChange={e => setSelectedLahanId(e.target.value)}
                  required
                >
                  <option value="">-- Pilih Lahan --</option>
                  {lahanList.map(lahan => (
                    <option key={lahan.id_lahan} value={lahan.id_lahan}>{lahan.nama_lahan}</option>
                  ))}
                </select>
              </div>
              <div>
                <label className="block text-sm font-medium text-gray-700 mb-2">Nama Lahan</label>
                <input
                  type="text"
                  name="nama_lahan"
                  value={formData.nama_lahan}
                  readOnly
                  className="w-full p-3 border border-gray-300 rounded-xl bg-gray-100"
                />
              </div>
              <div>
                <label className="block text-sm font-medium text-gray-700 mb-2">Luas Lahan (Hektar)</label>
                <input
                  type="number"
                  name="luas_lahan"
                  value={formData.luas_lahan}
                  readOnly
                  className="w-full p-3 border border-gray-300 rounded-xl bg-gray-100"
                />
              </div>
              <div>
                <label className="block text-sm font-medium text-gray-700 mb-2">Koordinat</label>
                <input
                  type="text"
                  name="location"
                  value={formData.location}
                  readOnly
                  className="w-full p-3 border border-gray-300 rounded-xl bg-gray-100"
                />
              </div>
              <div>
                <label className="block text-sm font-medium text-gray-700 mb-2">Umur Tanaman</label>
                <input
                  type="text"
                  value={umurTanaman}
                  readOnly
                  className="w-full p-3 border border-gray-300 rounded-xl bg-gray-100"
                />
              </div>
            </div>
            <div className="mt-6">
              <label className="block text-sm font-medium text-gray-700 mb-2">Lokasi Lahan di Peta</label>
              <div ref={mapRef} className="h-64 rounded-xl overflow-hidden" />
            </div>
            <div className="flex justify-end">
              <button
                type="submit"
                disabled={isSubmitting}
                className={`px-6 py-2 bg-emerald-600 text-white rounded-xl font-medium hover:bg-emerald-700 focus:outline-none focus:ring-2 focus:ring-emerald-500 focus:ring-offset-2 transition-colors duration-300 ${
                  isSubmitting ? 'opacity-50 cursor-not-allowed' : ''
                }`}
              >
                {isSubmitting ? 'Mengirim...' : 'Kirim'}
              </button>
            </div>
          </form>
        </div>
      </div>

      {/* Bottom Navigation */}
      <div className="fixed bottom-0 left-0 right-0 z-50">
        <BottomNavigationSearchHighlighted />
      </div>
    </div>
  );
};

export default AnalisisAlat;


