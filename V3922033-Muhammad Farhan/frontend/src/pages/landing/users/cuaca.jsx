import React, { useState, useEffect } from "react";
import { Home, ChevronRight, Cloud, Droplets, Wind, Sun, CloudRain, CloudLightning, CloudFog, Search, MapPin } from "lucide-react";
import BottomNavigationSearchHighlighted from "../../../components/users-component/bottombar/bottombar-analisis";

const WeatherForecast = () => {
  const [forecastData, setForecastData] = useState(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);
  const [searchCity, setSearchCity] = useState("");
  const [coordinates, setCoordinates] = useState({
    lat: -6.200000,
    lon: 106.816666
  });
  const [locationName, setLocationName] = useState("Jakarta, Indonesia");
  const [lahanList, setLahanList] = useState([]);
  const [selectedLahan, setSelectedLahan] = useState("");

  const API_KEY = "2c794beb1041861430f67328848d7d6b";

  // Ambil data lahan dari backend
  useEffect(() => {
    const fetchLahan = async () => {
      try {
        const user = JSON.parse(localStorage.getItem('user'));
        const userId = user?.id;
        const token = localStorage.getItem('token');
        const response = await fetch("https://agrinutriiot.tifpsdku.com/api/data-lahan", {
          headers: {
            'Authorization': `Bearer ${token}`,
            'Content-Type': 'application/json'
          }
        });
        const allLahan = await response.json();
        const filtered = allLahan.filter(lahan => String(lahan.user_id) === String(userId));
        setLahanList(filtered);
      } catch (err) {
        // Tidak perlu error khusus
      }
    };
    fetchLahan();
  }, []);

  // Fungsi untuk mendapatkan lokasi dari browser
  const getLocation = () => {
    if (navigator.geolocation) {
      setLoading(true);
      navigator.geolocation.getCurrentPosition(
        async (position) => {
          const { latitude, longitude } = position.coords;
          setCoordinates({ lat: latitude, lon: longitude });
          
          // Dapatkan nama lokasi dari koordinat
          try {
            const response = await fetch(
              `https://api.openweathermap.org/geo/1.0/reverse?lat=${latitude}&lon=${longitude}&limit=1&appid=${API_KEY}`
            );
            const data = await response.json();
            if (data[0]) {
              setLocationName(`${data[0].name}, ${data[0].country}`);
            }
          } catch (err) {
            console.error('Error getting location name:', err);
          }
          
          fetchWeatherData(latitude, longitude);
        },
        (error) => {
          console.error("Error getting location:", error);
          setError("Gagal mendapatkan lokasi. Menggunakan lokasi default.");
          fetchWeatherData(coordinates.lat, coordinates.lon);
        }
      );
    } else {
      setError("Browser Anda tidak mendukung geolocation");
      fetchWeatherData(coordinates.lat, coordinates.lon);
    }
  };

  // Fungsi untuk mencari kota
  const searchLocation = async (e) => {
    e.preventDefault();
    if (!searchCity.trim()) return;

    setLoading(true);
    try {
      const response = await fetch(
        `https://api.openweathermap.org/geo/1.0/direct?q=${searchCity}&limit=1&appid=${API_KEY}`
      );
      const data = await response.json();

      if (data.length > 0) {
        const { lat, lon, name, country } = data[0];
        setCoordinates({ lat, lon });
        setLocationName(`${name}, ${country}`);
        fetchWeatherData(lat, lon);
      } else {
        setError("Kota tidak ditemukan");
      }
    } catch (err) {
      console.error('Error searching location:', err);
      setError("Gagal mencari lokasi");
    }
  };

  const fetchWeatherData = async (lat, lon) => {
    try {
      setLoading(true);
      // Menggunakan forecast API untuk 7 hari
      const response = await fetch(
        `https://api.openweathermap.org/data/2.5/forecast?lat=${lat}&lon=${lon}&units=metric&appid=${API_KEY}`
      );
      
      if (!response.ok) {
        throw new Error('Gagal mengambil data cuaca');
      }
      
      const data = await response.json();
      
      // Get current weather
      const currentResponse = await fetch(
        `https://api.openweathermap.org/data/2.5/weather?lat=${lat}&lon=${lon}&units=metric&appid=${API_KEY}`
      );
      
      if (!currentResponse.ok) {
        throw new Error('Gagal mengambil data cuaca saat ini');
      }
      
      const currentData = await currentResponse.json();
      
      // Combine the data
      const combinedData = {
        current: {
          temp: currentData.main.temp,
          humidity: currentData.main.humidity,
          wind_speed: currentData.wind.speed,
          weather: currentData.weather,
        },
        daily: data.list.filter((item, index) => index % 8 === 0).slice(0, 7)
      };
      
      setForecastData(combinedData);
      setError(null);
    } catch (err) {
      console.error('Error fetching weather data:', err);
      setError('Gagal mengambil data cuaca');
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    getLocation();
  }, []);

  useEffect(() => {
    const user = JSON.parse(localStorage.getItem('user'));
    const token = localStorage.getItem('token');
    console.log('User login:', user);
    console.log('Token login:', token);
  }, []);

  const getWeatherIcon = (weatherId) => {
    if (weatherId >= 200 && weatherId < 300) return <CloudLightning className="w-8 h-8" />;
    if (weatherId >= 300 && weatherId < 600) return <CloudRain className="w-8 h-8" />;
    if (weatherId >= 600 && weatherId < 700) return <CloudFog className="w-8 h-8" />;
    if (weatherId >= 700 && weatherId < 800) return <Wind className="w-8 h-8" />;
    if (weatherId === 800) return <Sun className="w-8 h-8" />;
    return <Cloud className="w-8 h-8" />;
  };

  const formatDate = (timestamp) => {
    const date = new Date(timestamp * 1000);
    return new Intl.DateTimeFormat('id-ID', {
      weekday: 'long',
      year: 'numeric',
      month: 'long',
      day: 'numeric'
    }).format(date);
  };

  // Handler saat lahan dipilih
  const handleLahanChange = (e) => {
    const id = e.target.value;
    setSelectedLahan(id);
    const lahan = lahanList.find(l => String(l.id_lahan) === String(id));
    if (lahan && lahan.koordinat) {
      const [lat, lon] = lahan.koordinat.split(',').map(Number);
      setCoordinates({ lat, lon });
      setLocationName(lahan.nama_lahan);
      fetchWeatherData(lat, lon);
    }
  };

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

  return (
    <div className="min-h-screen bg-gradient-to-b from-emerald-500 to-emerald-600">
      <div className="container mx-auto max-w-6xl px-4 py-6 pb-24">
        {/* Header Section */}
        <div className="mb-4">
          <div className="flex items-center gap-2 text-white mb-2">
            <Home className="w-4 h-4" />
            <ChevronRight className="w-4 h-4" />
            <span className="text-sm">Prakiraan Cuaca</span>
          </div>
          <div className="flex items-center gap-3">
            <Cloud className="w-6 h-6 text-white" />
            <h1 className="text-xl font-bold text-white">Prakiraan Cuaca 8 Hari</h1>
          </div>
        </div>

        {/* Search and Location Section */}
        <div className="mb-6">
          {/* Switch Data Lahan */}
          <div className="mb-4">
            <div className="flex items-center gap-2 mb-1">
              <label htmlFor="switch-lahan" className="text-white text-sm font-medium whitespace-nowrap">Pilih Lokasi dari Data Lahan:</label>
              {/* Kosongkan jika ingin label dan select satu baris, atau gunakan flex-1 di select */}
            </div>
            <select
              id="switch-lahan"
              value={selectedLahan}
              onChange={handleLahanChange}
              className="w-full p-3 rounded-xl border border-emerald-300 text-gray-800 bg-white/95 backdrop-blur-sm focus:outline-none focus:ring-2 focus:ring-emerald-500"
              style={{ maxWidth: '100%' }}
            >
              <option value="">-- Pilih Lahan --</option>
              {lahanList.map(lahan => (
                <option key={lahan.id_lahan} value={lahan.id_lahan}>
                  {lahan.nama_lahan}
                </option>
              ))}
            </select>
          </div>
          <form onSubmit={searchLocation} className="flex gap-2 mb-4">
            <div className="relative flex-1">
              <input
                type="text"
                value={searchCity}
                onChange={(e) => setSearchCity(e.target.value)}
                placeholder="Cari kota..."
                className="w-full pl-10 pr-4 py-2 rounded-xl bg-white/95 backdrop-blur-sm focus:outline-none focus:ring-2 focus:ring-emerald-500"
              />
              <Search className="absolute left-3 top-2.5 w-4 h-4 text-gray-400" />
            </div>
            <button
              type="submit"
              className="px-4 py-2 bg-emerald-500 text-white rounded-xl hover:bg-emerald-600 transition-all duration-300"
            >
              Cari
            </button>
            <button
              type="button"
              onClick={getLocation}
              className="px-4 py-2 bg-emerald-500 text-white rounded-xl hover:bg-emerald-600 transition-all duration-300"
            >
              <MapPin className="w-5 h-5" />
            </button>
          </form>
          
          {error && (
            <div className="bg-red-500/10 border border-red-500/20 px-4 py-3 rounded-xl mb-4">
              <p className="text-red-600 text-sm">{error}</p>
            </div>
          )}

          <div className="bg-white/10 backdrop-blur-sm px-4 py-2 rounded-xl">
            <p className="text-white flex items-center gap-2">
              <MapPin className="w-4 h-4" />
              {locationName}
            </p>
          </div>
        </div>

        {/* Current Weather */}
        {forecastData && (
          <div className="bg-white/95 backdrop-blur-sm shadow-lg rounded-xl p-6 mb-6">
            <h2 className="text-lg font-bold text-gray-800 mb-4">Cuaca Hari Ini</h2>
            <div className="flex items-center justify-between">
              <div className="flex items-center gap-4">
                {getWeatherIcon(forecastData.current.weather[0].id)}
                <div>
                  <p className="text-3xl font-bold text-gray-800">
                    {Math.round(forecastData.current.temp)}°C
                  </p>
                  <p className="text-gray-600">
                    {forecastData.current.weather[0].description}
                  </p>
                </div>
              </div>
              <div className="space-y-2">
                <div className="flex items-center gap-2 text-gray-600">
                  <Droplets className="w-4 h-4" />
                  <span>{forecastData.current.humidity}% Kelembaban</span>
                </div>
                <div className="flex items-center gap-2 text-gray-600">
                  <Wind className="w-4 h-4" />
                  <span>{Math.round(forecastData.current.wind_speed * 3.6)} km/h</span>
                </div>
              </div>
            </div>
          </div>
        )}

        {/* Daily Forecast */}
        <div className="grid gap-4">
          {forecastData?.daily.map((day, index) => (
            <div key={index} className="bg-white/95 backdrop-blur-sm shadow-sm rounded-xl p-4">
              <div className="flex items-center justify-between">
                <div className="flex items-center gap-4">
                  {getWeatherIcon(day.weather[0].id)}
                  <div>
                    <p className="font-medium text-gray-800">
                      {index === 0 ? 'Hari ini' : formatDate(day.dt)}
                    </p>
                    <p className="text-sm text-gray-600">
                      {day.weather[0].description}
                    </p>
                  </div>
                </div>
                <div className="flex items-center gap-4">
                  <div className="text-right">
                    <p className="text-sm text-gray-600">Min/Max</p>
                    <p className="font-medium text-gray-800">
                      {Math.round(day.main.temp_min)}°/{Math.round(day.main.temp_max)}°C
                    </p>
                  </div>
                  <div className="flex items-center gap-2">
                    <Droplets className="w-4 h-4 text-gray-400" />
                    <span className="text-sm text-gray-600">{day.main.humidity}%</span>
                  </div>
                </div>
              </div>
            </div>
          ))}
        </div>
      </div>

      {/* Bottom Navigation */}
      <div className="fixed bottom-0 left-0 right-0 z-50 bg-white border-t border-gray-200">
        <BottomNavigationSearchHighlighted />
      </div>
    </div>
  );
};

export default WeatherForecast; 