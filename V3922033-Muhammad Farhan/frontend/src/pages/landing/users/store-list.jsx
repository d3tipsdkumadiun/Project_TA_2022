import React, { useRef, useEffect, useState } from "react";
import L from "leaflet";
import "leaflet/dist/leaflet.css";
import { Home, ChevronRight, LocateFixed, ExternalLink } from "lucide-react";
import BottomNavigationSearchHighlighted from "../../../components/users-component/bottombar/bottombar-analisis";

const StoreList = () => {
  const mapRef = useRef(null);
  const mapInstance = useRef(null);
  const markerRefs = useRef([]);
  const [userLocation, setUserLocation] = useState(null);
  const userMarkerRef = useRef(null);
  const [businesses, setBusinesses] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  // Fetch data dari API
  useEffect(() => {
    const fetchBusinesses = async () => {
      try {
        setLoading(true);
        const response = await fetch("https://agrinutriiot.tifpsdku.com/api/business");
        if (!response.ok) {
          throw new Error("Gagal mengambil data toko");
        }
        const data = await response.json();
        setBusinesses(data);
      } catch (err) {
        setError(err.message);
        setBusinesses([]);
      } finally {
        setLoading(false);
      }
    };

    fetchBusinesses();
  }, []);

  // Inisialisasi peta dan marker bisnis
  useEffect(() => {
    if (!mapRef.current || !businesses.length) return;
    if (mapInstance.current) return;

    const defaultLat = businesses[0]?.latitude || -7.53611;
    const defaultLng = businesses[0]?.longitude || 111.68;
    
    mapInstance.current = L.map(mapRef.current).setView([defaultLat, defaultLng], 14);
    L.tileLayer("https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png", {
      attribution: '&copy; <a href="https://www.openstreetmap.org/copyright">OpenStreetMap</a> contributors',
    }).addTo(mapInstance.current);
  }, [businesses]);

  // Tambahkan marker bisnis setiap kali data berubah
  useEffect(() => {
    if (!mapInstance.current || !businesses.length) return;
    
    // Hapus marker lama
    markerRefs.current.forEach((m) => mapInstance.current.removeLayer(m));
    
    // Custom icon toko
    const tokoIcon = L.icon({
      iconUrl: "https://cdn-icons-png.flaticon.com/512/190/190411.png",
      iconSize: [36, 36],
      iconAnchor: [18, 36],
      shadowUrl: "https://unpkg.com/leaflet@1.9.4/dist/images/marker-shadow.png",
      shadowSize: [41, 41],
      shadowAnchor: [13, 41],
    });

    markerRefs.current = businesses.map((store) => {
      // Card style lebih menarik, tanpa loading spinner, dengan icon kategori
      const categoryIcon = `<svg width='20' height='20' fill='none' stroke='#059669' stroke-width='2' viewBox='0 0 24 24' style='vertical-align:middle;margin-right:6px;'><circle cx='12' cy='12' r='10' stroke='#059669' stroke-width='2' fill='#e0f2f1'/><path d='M8 12h8M12 8v8' stroke='#059669' stroke-width='2' stroke-linecap='round'/></svg>`;
      // Gambar default jika coverPhoto tidak ada
      const defaultCover = 'https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=400&q=80'; // Unsplash: pertanian/toko

      // Fungsi untuk memperbesar resolusi gambar Googleusercontent
      function getSharpCover(url) {
        if (!url) return defaultCover;
        // Ganti w=xxx atau w123-h123 menjadi w600, dan tambahkan -k-no jika belum ada
        let newUrl = url.replace(/w\d+(-h\d+)?/, 'w600');
        if (!newUrl.includes('-k-no')) {
          newUrl = newUrl.replace(/(w600)/, 'w600-k-no');
        }
        return newUrl;
      }
      const sharpCover = store.coverPhoto ? getSharpCover(store.coverPhoto.trim()) : defaultCover;
      // Icon bintang SVG
      const starIcon = `<svg width='16' height='16' fill='#fbbf24' viewBox='0 0 20 20' style='display:inline;margin-right:3px;vertical-align:-2px;'><path d='M9.049 2.927c.3-.921 1.603-.921 1.902 0l1.286 3.967a1 1 0 00.95.69h4.178c.969 0 1.371 1.24.588 1.81l-3.385 2.46a1 1 0 00-.364 1.118l1.287 3.966c.3.922-.755 1.688-1.54 1.118l-3.385-2.46a1 1 0 00-1.175 0l-3.385 2.46c-.784.57-1.838-.196-1.54-1.118l1.287-3.966a1 1 0 00-.364-1.118l-3.385-2.46c-.783-.57-.38-1.81.588-1.81h4.178a1 1 0 00.95-.69l1.286-3.967z'/></svg>`;
      const popupContent = `
        <div style='min-width:220px;max-width:260px;background:#fff;border-radius:16px;box-shadow:0 2px 8px rgba(0,0,0,0.08);overflow:hidden;border:1px solid #f3f3f3;'>
          <div style='position:relative;width:100%;height:110px;background:#f3f3f3;display:flex;align-items:center;justify-content:center;'>
            <img 
              src='${sharpCover}' 
              alt='cover' 
              style='width:100%;height:110px;object-fit:cover;image-rendering:auto;border-top-left-radius:16px;border-top-right-radius:16px;display:none;' 
              onload='this.style.display="block";this.nextElementSibling.style.display="none";' 
              onerror="this.onerror=null;this.src='${defaultCover}';this.style.display='block';this.nextElementSibling.style.display='none';"
            />
            <div class='loading-spinner' style='position:absolute;top:50%;left:50%;transform:translate(-50%,-50%);width:32px;height:32px;border:4px solid #e5e7eb;border-top:4px solid #059669;border-radius:50%;animation:spin 1s linear infinite;'></div>
          </div>
          <style>@keyframes spin{0%{transform:rotate(0deg);}100%{transform:rotate(360deg);}}</style>
          <div style='padding:12px 14px;'>
            <div style='font-weight:bold;font-size:1.1rem;margin-bottom:2px;display:flex;align-items:center;'>${categoryIcon}${store.storeName}</div>
            <div style='color:#059669;font-size:0.95em;margin-bottom:2px;'>${store.category || "-"}</div>
            <div style='color:#555;margin-bottom:2px;'>${store.address}</div>
            <div style='color:#555;margin-bottom:2px;'>Telp: <a href='tel:${store.phone}' style='color:#059669;text-decoration:underline;'>${store.phone || "-"}</a></div>
            <div style='display:flex;align-items:center;margin-bottom:2px;'>
              ${starIcon}<span style='font-weight:bold;font-size:1.05em;margin-right:8px;'>${store.stars || "-"}</span>
              <span style='color:#888;font-size:0.97em;'>(${store.numberOfReviews || 0} ulasan)</span>
            </div>
            ${store.bizWebsite ? `<div style='margin-bottom:2px;'><a href='${store.bizWebsite}' target='_blank' style='color:#2563eb;text-decoration:underline;'>Website</a></div>` : ""}
            <div style='margin-top:8px;'>
              <a href='${store.googleUrl}' target='_blank' style='display:inline-block;background:#059669;color:#fff;padding:6px 14px;border-radius:6px;font-weight:bold;text-decoration:none;'>
                Arahkan <svg style='display:inline;margin-left:4px;vertical-align:middle;' width='16' height='16' fill='none' stroke='currentColor' stroke-width='2' viewBox='0 0 24 24'><path d='M5 12h14M12 5l7 7-7 7'/></svg>
              </a>
            </div>
          </div>
        </div>
      `;

      const marker = L.marker([store.latitude, store.longitude], { icon: tokoIcon })
        .addTo(mapInstance.current)
        .bindPopup(popupContent);
      return marker;
    });
  }, [businesses]);

  // Update marker lokasi saya jika userLocation berubah
  useEffect(() => {
    if (!mapInstance.current || !userLocation) return;
    if (userMarkerRef.current) {
      mapInstance.current.removeLayer(userMarkerRef.current);
    }
    const userIcon = L.icon({
      iconUrl: "https://cdn-icons-png.flaticon.com/512/149/149071.png",
      iconSize: [36, 36],
      iconAnchor: [18, 36],
      shadowUrl: "https://unpkg.com/leaflet@1.9.4/dist/images/marker-shadow.png",
      shadowSize: [41, 41],
      shadowAnchor: [13, 41],
    });
    userMarkerRef.current = L.marker(userLocation, { icon: userIcon })
      .addTo(mapInstance.current)
      .bindPopup("Lokasi Saya");
  }, [userLocation]);

  // Fungsi untuk ke lokasi user
  const handleLocateMe = () => {
    if (!navigator.geolocation) {
      alert("Browser tidak mendukung geolokasi.");
      return;
    }
    navigator.geolocation.getCurrentPosition(
      (pos) => {
        const { latitude, longitude } = pos.coords;
        setUserLocation([latitude, longitude]);
        if (mapInstance.current) {
          mapInstance.current.setView([latitude, longitude], 16);
          if (userMarkerRef.current) {
            userMarkerRef.current.openPopup();
          }
        }
      },
      () => {
        alert("Gagal mendapatkan lokasi Anda.");
      }
    );
  };

  if (loading) {
    return (
      <div className="min-h-screen bg-gradient-to-b from-emerald-500 to-emerald-600 flex items-center justify-center">
        <div className="text-white text-center">
          <div className="animate-spin rounded-full h-12 w-12 border-b-2 border-white mx-auto mb-4"></div>
          <p>Memuat data toko...</p>
        </div>
      </div>
    );
  }

  if (error) {
    return (
      <div className="min-h-screen bg-gradient-to-b from-emerald-500 to-emerald-600 flex items-center justify-center">
        <div className="text-white text-center">
          <p className="text-red-200 mb-4">{error}</p>
          <button 
            onClick={() => window.location.reload()} 
            className="bg-white text-emerald-600 px-4 py-2 rounded-lg font-bold hover:bg-emerald-50"
          >
            Coba Lagi
          </button>
        </div>
      </div>
    );
  }

  return (
    <div className="min-h-screen bg-gradient-to-b from-emerald-500 to-emerald-600 pb-16 relative">
      {/* Header Section */}
      <div className="container mx-auto px-4 pt-8 pb-2">
        <div className="flex items-center gap-2 text-white mb-2">
          <Home className="w-4 h-4" />
          <ChevronRight className="w-4 h-4" />
          <span className="text-sm">Toko Terdekat</span>
        </div>
        <h1 className="text-2xl font-bold text-white">Peta Toko Pupuk & Pertanian</h1>
      </div>

      {/* Tombol Lokasi Saya */}
      <button
        onClick={handleLocateMe}
        className="fixed z-[9999] right-6 top-28 md:top-24 bg-white shadow-lg rounded-full p-3 flex items-center gap-2 text-emerald-600 font-bold hover:bg-emerald-50 border border-emerald-100 transition-all duration-200"
        style={{ minWidth: 120 }}
      >
        <LocateFixed className="w-5 h-5 mr-1" /> Lokasi Saya
      </button>

      {/* Map Fullscreen */}
      <div className="w-full px-0 relative">
        <div ref={mapRef} className="w-full h-[calc(100vh-140px)] md:h-[calc(100vh-130px)] rounded-none" />
      </div>

      {/* Bottom Navigation */}
      <div className="fixed bottom-0 left-0 right-0 z-50">
        <BottomNavigationSearchHighlighted />
      </div>
    </div>
  );
};

export default StoreList;