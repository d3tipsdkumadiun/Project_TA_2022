import React, { useState, useEffect } from "react";
import {
  MapPin,
  Globe,
  Cloud,
  Clock,
  MapPin as MapPinIcon,
  Droplets,
  Wheat,
  Sprout,
  History,
  UserCircle2,
  HelpCircle,
  Sun,
  Store,
  Newspaper,
} from "lucide-react";
import BottomNavigation from "../../../components/users-component/bottombar/bottombar";
import { useNavigate } from "react-router-dom";

const Dashboard = () => {
  const [userData, setUserData] = useState(null);
  const [location, setLocation] = useState({
    city: "Mengambil lokasi...",
    temperature: "Loading...",
  });
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  const navigate = useNavigate();

  useEffect(() => {
    // Hapus pengecekan login user, dashboard boleh diakses tanpa login
    const user = JSON.parse(localStorage.getItem("user"));
    console.log("Token:", localStorage.getItem("token"));
    setUserData(user);
    getLocation();
  }, []);

  const getLocation = () => {
    if (navigator.geolocation) {
      navigator.geolocation.getCurrentPosition(
        async (position) => {
          const { latitude, longitude } = position.coords;
          try {
            // Get address from coordinates
            const response = await fetch(
              `https://nominatim.openstreetmap.org/reverse?format=json&lat=${latitude}&lon=${longitude}`
            );
            const data = await response.json();
            
            // Get weather data
            const weatherResponse = await fetch(
              `https://api.openweathermap.org/data/2.5/weather?lat=${latitude}&lon=${longitude}&appid=2c794beb1041861430f67328848d7d6b&units=metric&lang=id`
            );
            
            if (!weatherResponse.ok) {
              throw new Error(`Weather API error: ${weatherResponse.status}`);
            }
            
            const weatherData = await weatherResponse.json();

            if (!weatherData || !weatherData.main || !weatherData.main.temp) {
              throw new Error('Invalid weather data received');
            }

            setLocation({
              city: data.address.city || data.address.town || data.address.village || "Lokasi tidak diketahui",
              temperature: `${Math.round(weatherData.main.temp)}°C`,
            });
            setError(null);
          } catch (error) {
            console.error("Error fetching location data:", error);
            setError("Gagal mengambil data cuaca");
            setLocation({
              city: "Lokasi tidak diketahui",
              temperature: "Error",
            });
          }
          setLoading(false);
        },
        (error) => {
          console.error("Error getting location:", error);
          setError("Akses lokasi ditolak");
          setLocation({
            city: "Akses lokasi ditolak",
            temperature: "Error",
          });
          setLoading(false);
        }
      );
    } else {
      setError("Geolocation tidak didukung");
      setLocation({
        city: "Geolocation tidak didukung",
        temperature: "Error",
      });
      setLoading(false);
    }
  };

  const menuItems = [
    { icon: <Wheat className="w-6 h-6" />, label: "Lahan", path: "/analisis-alat" },
    { icon: <Cloud className="w-6 h-6" />, label: "Cuaca", path: "/cuaca" },
    { icon: <History className="w-6 h-6" />, label: "History", path: "/history" },
    { icon: <Store className="w-6 h-6" />, label: "Toko", path: "/store" },
    { icon: <Newspaper className="w-6 h-6" />, label: "Berita", path: "/news" },
    { icon: <MapPinIcon className="w-6 h-6" />, label: "Data Lahan", path: "/data-lahan" },
  ];

  return (
    <div className="min-h-screen bg-gradient-to-b from-emerald-500 to-emerald-600">
      {/* Header Profile Section */}
      <div className="p-4 text-white">
        <div className="container mx-auto max-w-6xl">
          <div className="flex items-center justify-between mb-4">
            <div className="flex items-center gap-4">
              <img
                src={`https://ui-avatars.com/api/?name=${
                  userData?.nama_pengguna || "User"
                }&background=random`}
                alt="Profile"
                className="w-12 h-12 rounded-full border-2 border-white/20"
              />
              <div>
                <h1 className="text-xl font-semibold">
                  {userData?.nama_pengguna || "Silahkan Login"}
                </h1>
                <p className="text-sm text-white/80">
                  {new Date().toLocaleDateString("id-ID", {
                    weekday: "long",
                    year: "numeric",
                    month: "long",
                    day: "numeric",
                  })}
                </p>
              </div>
            </div>
            <div className="text-3xl font-bold bg-white/10 px-4 py-2 rounded-xl">
              {loading ? (
                <div className="animate-pulse">...</div>
              ) : error ? (
                <div className="text-sm text-red-200">{error}</div>
              ) : (
                location.temperature
              )}
            </div>
          </div>

          {/* Location Card */}
          <div className="bg-white/10 backdrop-blur-sm rounded-xl p-4 mb-4">
            <div className="flex items-center gap-2">
              <MapPinIcon className="text-white" size={20} />
              <p className="text-sm text-white font-medium">{location.city}</p>
              {error && (
                <p className="text-xs text-red-200 ml-2">{error}</p>
              )}
            </div>
          </div>
        </div>
      </div>

      {/* Menu Grid Section */}
      <div className="bg-gray-50 min-h-screen rounded-t-3xl -mt-4">
        <div className="container mx-auto max-w-6xl px-4 pt-8">
          <div className="grid grid-cols-3 gap-4 mb-8">
            {menuItems.map((item, index) => (
              <div
                key={index}
                onClick={() => navigate(item.path)}
                className="bg-white p-4 rounded-xl shadow-sm flex flex-col items-center justify-center aspect-square hover:shadow-md hover:scale-105 transition-all duration-300 cursor-pointer"
              >
                <div className="text-emerald-500 mb-2">{item.icon}</div>
                <span className="text-sm font-medium text-gray-700">{item.label}</span>
              </div>
            ))}
          </div>

          {/* Carousel Section */}
          <div className="relative mb-8 rounded-xl overflow-hidden shadow-lg">
            <img
              src="https://images.unsplash.com/photo-1560493676-04071c5f467b?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1374&q=80"
              alt="Carousel"
              className="w-full h-48 object-cover rounded-xl"
            />
            <div className="absolute bottom-4 left-0 right-0 flex justify-center space-x-2">
              <div className="w-2 h-2 rounded-full bg-white"></div>
              <div className="w-2 h-2 rounded-full bg-white/50"></div>
              <div className="w-2 h-2 rounded-full bg-white/50"></div>
            </div>
          </div>

          {/* Card Utama */}
          <h2 className="text-xl font-bold mb-4 text-gray-800">LAHAN ANDA</h2>
          <div className="bg-white rounded-xl p-4 shadow-sm mb-4 hover:shadow-md transition-shadow duration-300">
            <div className="flex items-start gap-4">
              <div className="w-16 h-16 bg-emerald-50 rounded-xl flex items-center justify-center">
                <img
                  src="https://raw.githubusercontent.com/FortAwesome/Font-Awesome/6.x/svgs/solid/wheat-awn.svg"
                  alt="Padi"
                  className="w-8 h-8"
                  style={{
                    filter:
                      "invert(48%) sepia(79%) saturate(2476%) hue-rotate(86deg) brightness(90%) contrast(95%)",
                  }}
                />
              </div>

              <div className="flex-1">
                <div className="flex justify-between items-start mb-2">
                  <div>
                    <a href="/hasilanalisalahan" className="hover:underline">
                      <h2 className="text-lg font-bold">
                        <span className="text-emerald-600">Padi</span>
                        <span className="text-gray-800"> Raja Lele</span>
                      </h2>
                    </a>
                    <p className="text-gray-400 text-sm">
                      Ditanam 23 Januari 2021
                    </p>
                  </div>
                  <div className="flex items-center gap-2 bg-emerald-50 px-3 py-1 rounded-lg">
                    <Cloud className="w-5 h-5 text-emerald-500" />
                    <span className="text-xl font-bold text-emerald-600">
                      {loading ? "..." : location.temperature}
                    </span>
                  </div>
                </div>

                <div className="flex flex-wrap gap-2 items-center">
                  <span className="px-3 py-1 bg-emerald-100 text-emerald-700 text-sm rounded-lg">
                    HST 30
                  </span>
                  <div className="flex items-center gap-1 text-gray-500 text-sm">
                    <Clock className="w-4 h-4" />
                    <span>1 Bulan</span>
                  </div>
                  <div className="flex items-center gap-1 text-gray-500 text-sm">
                    <MapPinIcon className="w-4 h-4" />
                    <span>{location.city || "Lokasi tidak diketahui"}</span>
                  </div>
                  <span className="px-3 py-1 bg-amber-100 text-amber-800 text-sm rounded-lg">
                    1 hektar
                  </span>
                </div>
              </div>
            </div>
          </div>

          {/* Latest News Section */}
          <div className="mb-8">
            <h2 className="text-xl font-bold mb-4 text-gray-800">BERITA TERBARU</h2>

            {/* Main News Card */}
            <div className="bg-white rounded-xl overflow-hidden shadow-sm mb-4 hover:shadow-md transition-shadow duration-300">
              <img
                src="https://images.unsplash.com/photo-1439853949127-fa647821eba0?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1374&q=80"
                alt="News"
                className="w-full h-48 object-cover"
              />
              <div className="p-4">
                <h3 className="font-semibold mb-2 text-gray-800">
                  Tips Merawat Tanaman Padi di Musim Hujan
                </h3>
                <p className="text-gray-600 text-sm mb-2">
                  Pelajari cara merawat tanaman padi Anda selama musim hujan untuk hasil panen yang optimal.
                </p>
                <div className="flex items-center text-gray-500 text-xs">
                  <span className="mr-2">Admin</span>
                  <span>4 menit yang lalu</span>
                </div>
              </div>
            </div>

            {/* Small News Cards */}
            {[
              {
                title: "Panduan Pemupukan yang Tepat untuk Tanaman Padi",
                image:
                  "https://images.unsplash.com/photo-1447752875215-b2761acb3c5d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1470&q=80",
              },
              {
                title: "Cara Mengatasi Hama pada Tanaman Padi",
                image:
                  "https://images.unsplash.com/photo-1470252649378-9c29740c9fa8?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1470&q=80",
              },
            ].map((item, index) => (
              <div
                key={index}
                className="flex gap-4 bg-white p-4 rounded-xl shadow-sm mb-4 hover:shadow-md transition-shadow duration-300"
              >
                <div className="flex-1">
                  <h3 className="font-semibold text-sm mb-2 text-gray-800">{item.title}</h3>
                  <div className="flex items-center text-gray-500 text-xs">
                    <span className="mr-2">Admin</span>
                    <span>4 menit yang lalu</span>
                  </div>
                </div>
                <img
                  src={item.image}
                  alt="News thumbnail"
                  className="w-20 h-20 object-cover rounded-lg"
                />
              </div>
            ))}

            <button className="w-full py-3 bg-emerald-50 text-emerald-600 rounded-xl font-medium flex items-center justify-center gap-2 hover:bg-emerald-100 transition-colors duration-300">
              MUAT LEBIH BANYAK
              <svg
                className="animate-spin h-4 w-4 text-emerald-600"
                xmlns="http://www.w3.org/2000/svg"
                fill="none"
                viewBox="0 0 24 24"
              >
                <circle
                  className="opacity-25"
                  cx="12"
                  cy="12"
                  r="10"
                  stroke="currentColor"
                  strokeWidth="4"
                ></circle>
                <path
                  className="opacity-75"
                  fill="currentColor"
                  d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"
                ></path>
              </svg>
            </button>
          </div>
        </div>
      </div>
      <BottomNavigation />
    </div>
  );
};

export default Dashboard;
