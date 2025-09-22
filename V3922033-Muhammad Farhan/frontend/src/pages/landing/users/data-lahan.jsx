import React, { useState, useEffect, useRef } from "react";
import { MapPin, Home, ChevronRight, Plus, Edit, Trash2, Search } from "lucide-react";
import BottomNavigation from "../../../components/users-component/bottombar/bottombar";
import { useNavigate } from "react-router-dom";
import L from "leaflet";
import "leaflet/dist/leaflet.css";

// Fix untuk ikon marker Leaflet
import icon from 'leaflet/dist/images/marker-icon.png';
import iconShadow from 'leaflet/dist/images/marker-shadow.png';
import iconRetina from 'leaflet/dist/images/marker-icon-2x.png';

let DefaultIcon = L.icon({
  iconUrl: icon,
  iconRetinaUrl: iconRetina,
  shadowUrl: iconShadow,
  iconSize: [25, 41],
  iconAnchor: [12, 41],
  popupAnchor: [1, -34],
  shadowSize: [41, 41]
});

L.Marker.prototype.options.icon = DefaultIcon;

const DataLahan = () => {
  const [lahanData, setLahanData] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);
  const [showModal, setShowModal] = useState(false);
  const [selectedLahan, setSelectedLahan] = useState(null);
  const [formData, setFormData] = useState({
    nama_lahan: "",
    luas_lahan: "",
    tanggal_tanam: "",
    koordinat: "",
  });
  const [selectedPosition, setSelectedPosition] = useState(null);
  const [searchQuery, setSearchQuery] = useState("");
  const mapRef = useRef(null);
  const mapInstance = useRef(null);
  const markerRef = useRef(null);
  const [showMapModal, setShowMapModal] = useState(false);

  const navigate = useNavigate();

  useEffect(() => {
    const user = JSON.parse(localStorage.getItem('user'));
    const token = localStorage.getItem('token');
    console.log('User login:', user);
    console.log('Token login:', token);
    const userId = user?.id;
    fetchLahanData();
  }, []);

  useEffect(() => {
    if (showModal && !mapInstance.current) {
      initMap();
    }
  }, [showModal]);

  // Cek login user
  useEffect(() => {
    const user = JSON.parse(localStorage.getItem('user'));
    if (!user) {
      window.location.href = '/login';
    }
  }, []);

  const initMap = () => {
    if (!mapRef.current) return;

    const map = L.map(mapRef.current).setView([-7.2575, 112.7521], 13);

    L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
      attribution: '&copy; <a href="https://www.openstreetmap.org/copyright">OpenStreetMap</a> contributors'
    }).addTo(map);

    mapInstance.current = map;

    // Tambahkan marker
    const marker = L.marker([-7.2575, 112.7521], {
      draggable: true
    }).addTo(map);

    markerRef.current = marker;

    // Event listener untuk marker
    marker.on('dragend', () => {
      const position = marker.getLatLng();
      setSelectedPosition([position.lat, position.lng]);
    });

    // Event listener untuk klik peta
    map.on('click', (e) => {
      const position = e.latlng;
      marker.setLatLng(position);
      setSelectedPosition([position.lat, position.lng]);
    });

    // Tambahkan kontrol pencarian di kanan atas, sejajar dengan zoom
    const searchControl = L.Control.extend({
      options: {
        position: 'topright'
      },
      onAdd: function() {
        const container = L.DomUtil.create('div', 'leaflet-bar leaflet-control leaflet-control-custom');
        container.style.display = 'flex';
        container.style.alignItems = 'center';
        const form = L.DomUtil.create('form', '', container);
        form.style.display = 'flex';
        form.style.alignItems = 'center';
        form.style.margin = '0';
        form.onsubmit = function(e) { e.preventDefault(); };
        const input = L.DomUtil.create('input', 'search-input', form);
        input.type = 'text';
        input.placeholder = 'Cari lokasi...';
        input.style.padding = '5px';
        input.style.width = '120px';
        input.style.border = '1px solid #ccc';
        input.style.borderRadius = '4px 0 0 4px';
        input.style.outline = 'none';
        input.autocomplete = 'off';
        const button = L.DomUtil.create('button', '', form);
        button.type = 'submit';
        button.innerHTML = '🔍';
        button.style.padding = '5px 10px';
        button.style.border = '1px solid #ccc';
        button.style.borderLeft = 'none';
        button.style.background = '#fff';
        button.style.borderRadius = '0 4px 4px 0';
        button.style.cursor = 'pointer';
        // Event submit form
        form.addEventListener('submit', async (e) => {
          e.preventDefault();
          const query = input.value;
          if (!query) return;
          try {
            const response = await fetch(
              `https://nominatim.openstreetmap.org/search?format=json&q=${encodeURIComponent(query)}`
            );
            const data = await response.json();
            if (data.length > 0) {
              const result = data[0];
              const lat = parseFloat(result.lat);
              const lng = parseFloat(result.lon);
              map.setView([lat, lng], 15);
              marker.setLatLng([lat, lng]);
              setSelectedPosition([lat, lng]);
            }
          } catch (err) {
            alert('Gagal mencari lokasi');
          }
        });
        return container;
      }
    });

    map.addControl(new searchControl());
  };

  const fetchLahanData = async () => {
    try {
      const user = JSON.parse(localStorage.getItem('user'));
      const userId = user?.id;
      const token = localStorage.getItem('token');
      console.log('[FETCH] Mulai ambil data lahan, userId:', userId, 'token:', token);
      const response = await fetch("https://agrinutriiot.tifpsdku.com/api/data-lahan", {
        headers: {
          'Authorization': `Bearer ${token}`,
          'Content-Type': 'application/json'
        }
      });
      if (!response.ok) throw new Error("Gagal mengambil data lahan");
      const allLahan = await response.json();
      console.log('[FETCH] Data lahan dari backend:', allLahan);
      const filtered = allLahan.filter(lahan => String(lahan.user_id) === String(userId));
      setLahanData(filtered);
    } catch (err) {
      setError(err.message);
      console.error('[FETCH] Error:', err);
    } finally {
      setLoading(false);
    }
  };

  const handleFormChange = (e) => {
    const { name, value } = e.target;
    setFormData((prev) => ({ ...prev, [name]: value }));
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    try {
      const url = selectedLahan
        ? `https://agrinutriiot.tifpsdku.com/api/data-lahan/${selectedLahan.id_lahan}`
        : "https://agrinutriiot.tifpsdku.com/api/data-lahan";
      const method = selectedLahan ? "PUT" : "POST";
      const token = localStorage.getItem('token');
      const bodyData = {
        ...formData,
        koordinat: selectedPosition ? `${selectedPosition[0]}, ${selectedPosition[1]}` : "",
      };
      console.log(`[${method}] Data yang akan dikirim:`, bodyData);
      const response = await fetch(url, {
        method,
        headers: {
          "Content-Type": "application/json",
          'Authorization': `Bearer ${token}`
        },
        body: JSON.stringify(bodyData),
      });
      const responseData = await response.json();
      console.log(`[${method}] Response dari backend:`, responseData);
      if (!response.ok) throw new Error("Gagal menyimpan data");
      setShowModal(false);
      fetchLahanData();
      resetForm();
    } catch (err) {
      setError(err.message);
      console.error('[SUBMIT] Error:', err);
    }
  };

  const handleDelete = async (id) => {
    if (!window.confirm("Apakah Anda yakin ingin menghapus data ini?")) return;
    try {
      const token = localStorage.getItem('token');
      console.log('[DELETE] Akan menghapus data lahan id:', id);
      const response = await fetch(`https://agrinutriiot.tifpsdku.com/api/data-lahan/${id}`, {
        method: "DELETE",
        headers: {
          'Authorization': `Bearer ${token}`
        }
      });
      const responseData = await response.json();
      console.log('[DELETE] Response dari backend:', responseData);
      if (!response.ok) throw new Error("Gagal menghapus data");
      fetchLahanData();
    } catch (err) {
      setError(err.message);
      console.error('[DELETE] Error:', err);
    }
  };

  const resetForm = () => {
    setFormData({
      nama_lahan: "",
      luas_lahan: "",
      tanggal_tanam: "",
      koordinat: "",
    });
    setSelectedLahan(null);
    setSelectedPosition(null);
    if (mapInstance.current) {
      mapInstance.current.remove();
      mapInstance.current = null;
    }
  };

  const handleSearch = (e) => {
    setSearchQuery(e.target.value);
  };

  const filteredLahan = lahanData.filter((lahan) =>
    lahan.nama_lahan.toLowerCase().includes(searchQuery.toLowerCase())
  );

  const openMapModal = () => {
    setShowMapModal(true);
    setTimeout(() => {
      if (!mapInstance.current) {
        initMap();
      } else {
        mapInstance.current.invalidateSize();
      }
    }, 100);
  };

  const closeMapModal = () => {
    setShowMapModal(false);
  };

  const handleGetCurrentLocation = () => {
    if (navigator.geolocation) {
      navigator.geolocation.getCurrentPosition(
        (position) => {
          const lat = position.coords.latitude;
          const lng = position.coords.longitude;
          if (mapInstance.current && markerRef.current) {
            mapInstance.current.setView([lat, lng], 16);
            markerRef.current.setLatLng([lat, lng]);
          }
          setSelectedPosition([lat, lng]);
        },
        (err) => {
          alert('Gagal mendapatkan lokasi: ' + err.message);
        }
      );
    } else {
      alert('Geolokasi tidak didukung browser ini.');
    }
  };

  return (
    <div className="min-h-screen bg-gradient-to-b from-emerald-500 to-emerald-600 pb-16">
      <div className="container mx-auto px-4 py-8">
        {/* Header Section */}
        <div className="mb-6">
          <div className="flex items-center gap-2 text-white mb-2">
            <Home className="w-4 h-4" />
            <ChevronRight className="w-4 h-4" />
            <span className="text-sm">Data Lahan</span>
          </div>
          <div className="flex justify-between items-center">
            <h1 className="text-2xl font-bold text-white">Data Lahan</h1>
            <button
              onClick={() => {
                resetForm();
                setShowModal(true);
              }}
              className="bg-white text-emerald-600 px-4 py-2 rounded-xl flex items-center gap-2 hover:bg-emerald-50 transition-colors"
            >
              <Plus className="w-5 h-5" />
              Tambah Lahan
            </button>
          </div>
        </div>

        {/* Search Bar */}
        <div className="mb-6">
          <div className="relative">
            <input
              type="text"
              placeholder="Cari lahan..."
              value={searchQuery}
              onChange={handleSearch}
              className="w-full p-4 pl-12 bg-white/10 backdrop-blur-sm rounded-xl text-white placeholder-white/70 focus:outline-none focus:ring-2 focus:ring-white"
            />
            <Search className="absolute left-4 top-1/2 transform -translate-y-1/2 text-white/70" />
          </div>
        </div>

        {/* Lahan List */}
        <div className="space-y-4">
          {loading ? (
            <div className="text-center text-white">Memuat data...</div>
          ) : error ? (
            <div className="text-center text-red-200">{error}</div>
          ) : (
            filteredLahan.map((lahan) => (
              <div
                key={lahan.id_lahan}
                className="bg-white rounded-xl p-4 shadow-sm hover:shadow-md transition-all duration-300"
              >
                <div className="flex justify-between items-start">
                  <div>
                    <h2 className="text-lg font-bold text-gray-800">{lahan.nama_lahan}</h2>
                    <p className="text-sm text-gray-500">
                      Luas: {lahan.luas_lahan} hektar
                    </p>
                    <p className="text-sm text-gray-500">
                      Tanggal Tanam: {new Date(lahan.tanggal_tanam).toLocaleDateString("id-ID")}
                    </p>
                    {lahan.koordinat && (
                      <p className="text-sm text-gray-500">
                        Koordinat: {lahan.koordinat}
                      </p>
                    )}
                  </div>
                  <div className="flex gap-2">
                    <button
                      onClick={() => {
                        setSelectedLahan(lahan);
                        setFormData({
                          nama_lahan: lahan.nama_lahan,
                          luas_lahan: lahan.luas_lahan,
                          tanggal_tanam: lahan.tanggal_tanam,
                          koordinat: lahan.koordinat,
                        });
                        if (lahan.koordinat) {
                          const [lat, lng] = lahan.koordinat.split(",").map(Number);
                          setSelectedPosition([lat, lng]);
                        }
                        setShowModal(true);
                      }}
                      className="p-2 text-emerald-600 hover:bg-emerald-50 rounded-lg"
                    >
                      <Edit className="w-5 h-5" />
                    </button>
                    <button
                      onClick={() => handleDelete(lahan.id_lahan)}
                      className="p-2 text-red-600 hover:bg-red-50 rounded-lg"
                    >
                      <Trash2 className="w-5 h-5" />
                    </button>
                  </div>
                </div>
              </div>
            ))
          )}
        </div>
      </div>

      {/* Modal */}
      {showModal && (
        <div className="fixed inset-0 bg-black/50 flex items-center justify-center p-4">
          <div className="bg-white rounded-xl p-6 w-full max-w-md">
            <h2 className="text-xl font-bold text-gray-800 mb-4">
              {selectedLahan ? "Edit Lahan" : "Tambah Lahan Baru"}
            </h2>
            <form onSubmit={handleSubmit} className="space-y-4">
              <div>
                <label className="block text-sm font-medium text-gray-700 mb-1">
                  Nama Lahan
                </label>
                <input
                  type="text"
                  name="nama_lahan"
                  value={formData.nama_lahan}
                  onChange={handleFormChange}
                  className="w-full p-3 border border-gray-300 rounded-xl focus:ring-2 focus:ring-emerald-500 focus:border-emerald-500"
                  required
                />
              </div>
              <div>
                <label className="block text-sm font-medium text-gray-700 mb-1">
                  Luas Lahan (Hektar)
                </label>
                <input
                  type="number"
                  step="0.01"
                  name="luas_lahan"
                  value={formData.luas_lahan}
                  onChange={handleFormChange}
                  className="w-full p-3 border border-gray-300 rounded-xl focus:ring-2 focus:ring-emerald-500 focus:border-emerald-500"
                  required
                />
              </div>
              <div>
                <label className="block text-sm font-medium text-gray-700 mb-1">
                  Tanggal Tanam
                </label>
                <input
                  type="date"
                  name="tanggal_tanam"
                  value={formData.tanggal_tanam}
                  onChange={handleFormChange}
                  className="w-full p-3 border border-gray-300 rounded-xl focus:ring-2 focus:ring-emerald-500 focus:border-emerald-500"
                  required
                />
              </div>
              <div>
                <label className="block text-sm font-medium text-gray-700 mb-1">
                  Pilih Lokasi di Peta
                </label>
                <button
                  type="button"
                  onClick={openMapModal}
                  className="w-full p-3 border border-gray-300 rounded-xl bg-emerald-50 hover:bg-emerald-100 text-emerald-700 mb-2"
                >
                  Pilih/Atur Lokasi di Peta
                </button>
                {selectedPosition && (
                  <p className="mt-2 text-sm text-gray-500">
                    Koordinat: {selectedPosition[0]}, {selectedPosition[1]}
                  </p>
                )}
              </div>
              <div className="flex justify-end gap-3">
                <button
                  type="button"
                  onClick={() => {
                    setShowModal(false);
                    resetForm();
                  }}
                  className="px-4 py-2 text-gray-600 hover:bg-gray-100 rounded-xl"
                >
                  Batal
                </button>
                <button
                  type="submit"
                  className="px-4 py-2 bg-emerald-600 text-white rounded-xl hover:bg-emerald-700"
                >
                  {selectedLahan ? "Update" : "Simpan"}
                </button>
              </div>
            </form>
          </div>
        </div>
      )}

      {showMapModal && (
        <div className="fixed inset-0 bg-black/70 flex items-center justify-center z-50">
          <div className="bg-white rounded-xl p-4 w-full max-w-2xl h-[80vh] flex flex-col relative">
            <button
              onClick={closeMapModal}
              className="absolute top-2 right-2 bg-gray-200 hover:bg-gray-300 rounded-full p-2 z-10"
              title="Tutup"
            >
              ✕
            </button>
            <h3 className="text-lg font-bold mb-2">Pilih Lokasi di Peta</h3>
            <div className="flex gap-2 mb-2">
              <button
                onClick={handleGetCurrentLocation}
                className="px-3 py-1 bg-emerald-600 text-white rounded hover:bg-emerald-700"
              >
                Ambil Lokasi Saya Sekarang
              </button>
            </div>
            <div ref={mapRef} className="flex-1 rounded-xl overflow-hidden" style={{ minHeight: 350 }}></div>
            <div className="mt-2 flex justify-end gap-2">
              <button
                onClick={closeMapModal}
                className="px-4 py-2 bg-emerald-600 text-white rounded-xl hover:bg-emerald-700"
              >
                Pilih Lokasi Ini
              </button>
            </div>
          </div>
        </div>
      )}

      <BottomNavigation />
    </div>
  );
};

export default DataLahan; 