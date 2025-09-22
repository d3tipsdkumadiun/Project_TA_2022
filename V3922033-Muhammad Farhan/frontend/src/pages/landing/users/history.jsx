import React, { useState, useEffect } from "react";
import { useNavigate } from "react-router-dom";
import { Home, ChevronRight, History as HistoryIcon, RefreshCw, Eye, Search } from "lucide-react";
import BottomNavigationFavoritesHighlighted from "../../../components/users-component/bottombar/bottombar-history";

const History = () => {
  const [historyData, setHistoryData] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);
  const [searchTerm, setSearchTerm] = useState("");
  const [currentPage, setCurrentPage] = useState(1);
  const itemsPerPage = 8; // Menampilkan 8 item per halaman
  const navigate = useNavigate();
  const [lahanList, setLahanList] = useState([]);

  // Cek login user
  useEffect(() => {
    const user = JSON.parse(localStorage.getItem('user'));
    if (!user) {
      window.location.href = '/login';
    }
  }, []);

  useEffect(() => {
    const user = JSON.parse(localStorage.getItem('user'));
    const token = localStorage.getItem('token');
    console.log('User login:', user);
    console.log('Token login:', token);
  }, []);

  const fetchData = async () => {
    try {
      setLoading(true);
      // Ambil semua lahan milik user login
      const user = JSON.parse(localStorage.getItem('user'));
      const userId = user?.id;
      const token = localStorage.getItem('token');
      const lahanResponse = await fetch('https://agrinutriiot.tifpsdku.com/api/data-lahan', {
        headers: {
          'Authorization': `Bearer ${token}`,
          'Content-Type': 'application/json'
        }
      });
      const allLahan = await lahanResponse.json();
      const lahanUser = allLahan.filter(lahan => String(lahan.user_id) === String(userId));
      const lahanIds = lahanUser.map(lahan => String(lahan.id_lahan));
      // Ambil semua data sensor
      const response = await fetch('https://agrinutriiot.tifpsdku.com/api/data-sensor');
      if (!response.ok) {
        throw new Error('Gagal mengambil data');
      }
      const data = await response.json();
      // Filter data sensor yang id_lahan-nya milik user
      const filtered = data.filter(item => lahanIds.includes(String(item.id_lahan)));
      const transformedData = filtered.map((item, index) => {
        const lahan = lahanUser.find(l => String(l.id_lahan) === String(item.id_lahan));
        return {
        no: index + 1,
        tanggal: new Date(item.created_at).toLocaleDateString('id-ID', {
          year: 'numeric',
          month: 'long',
          day: 'numeric',
          hour: '2-digit',
          minute: '2-digit'
        }),
          ukuranLahan: lahan ? `${lahan.luas_lahan || 0} Ha` : '-',
          nama_lahan: lahan ? lahan.nama_lahan : '-',
          location: lahan ? lahan.koordinat : '-',
        id: item.id
        };
      });
      setHistoryData(transformedData);
    } catch (error) {
      console.error('Error:', error);
      setError('Terjadi kesalahan saat mengambil data. Silakan coba lagi.');
    } finally {
      setLoading(false);
    }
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
    if (lahanList.length > 0) {
      fetchData();
    }
  }, [lahanList]);

  const handleDetail = (id) => {
    navigate(`/hasilanalisalahan/${id}`);
  };

  // Filter data berdasarkan pencarian
  const filteredData = historyData.filter(item =>
    item.nama_lahan.toLowerCase().includes(searchTerm.toLowerCase())
  );

  // Pagination
  const indexOfLastItem = currentPage * itemsPerPage;
  const indexOfFirstItem = indexOfLastItem - itemsPerPage;
  const currentItems = filteredData.slice(indexOfFirstItem, indexOfLastItem);
  const totalPages = Math.ceil(filteredData.length / itemsPerPage);

  const paginate = (pageNumber) => setCurrentPage(pageNumber);

  if (loading) {
    return (
      <div className="min-h-screen bg-gradient-to-b from-emerald-500 to-emerald-600 flex items-center justify-center">
        <div className="animate-spin rounded-full h-32 w-32 border-t-2 border-b-2 border-white"></div>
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
            <span className="text-sm">Riwayat Analisis</span>
          </div>
          <div className="flex items-center justify-between">
            <div className="flex items-center gap-3">
              <HistoryIcon className="w-6 h-6 text-white" />
              <h1 className="text-xl font-bold text-white">Riwayat Analisis</h1>
            </div>
          </div>
        </div>

        {/* Table Section */}
        <div className="bg-white/95 backdrop-blur-sm shadow-lg rounded-xl overflow-hidden">
          {error && (
            <div className="bg-red-500/10 border border-red-500/20 m-4 px-4 py-3 rounded-xl" role="alert">
              <div className="flex items-center gap-2 text-red-600">
                <svg className="w-5 h-5" viewBox="0 0 20 20" fill="currentColor">
                  <path fillRule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zM8.707 7.293a1 1 0 00-1.414 1.414L8.586 10l-1.293 1.293a1 1 0 101.414 1.414L10 11.414l1.293 1.293a1 1 0 001.414-1.414L11.414 10l1.293-1.293a1 1 0 00-1.414-1.414L10 8.586 8.707 7.293z" clipRule="evenodd" />
                </svg>
                <span className="text-sm font-medium">{error}</span>
              </div>
            </div>
          )}
          
          <div className="p-4">
            <div className="flex flex-col sm:flex-row justify-between items-start sm:items-center gap-4 mb-4">
              <h2 className="text-lg font-semibold text-gray-800">Data Riwayat Analisis Tanah</h2>
              <div className="flex items-center gap-2 w-full sm:w-auto">
                <div className="relative flex-1 sm:flex-none">
                  <input
                    type="text"
                    placeholder="Cari nama lahan..."
                    value={searchTerm}
                    onChange={(e) => setSearchTerm(e.target.value)}
                    className="w-full sm:w-64 pl-10 pr-4 py-2 text-sm border rounded-lg focus:outline-none focus:ring-2 focus:ring-emerald-500"
                  />
                  <Search className="absolute left-3 top-2.5 h-4 w-4 text-gray-400" />
                </div>
                <button 
                  onClick={fetchData}
                  className="flex items-center px-4 py-2 bg-emerald-500 text-white rounded-lg hover:bg-emerald-600 transition-all duration-300 shadow-sm hover:shadow text-sm"
                >
                  <RefreshCw className="h-4 w-4 mr-2" />
                  <span className="font-medium">Refresh</span>
                </button>
              </div>
            </div>

            <div className="overflow-x-auto rounded-lg border border-gray-100">
              <table className="w-full text-sm text-left text-gray-700">
                <thead>
                  <tr className="bg-gray-50 border-b">
                    <th className="px-4 py-3 text-sm font-semibold w-16">No</th>
                    <th className="px-4 py-3 text-sm font-semibold">Nama Lahan</th>
                    <th className="px-4 py-3 text-sm font-semibold w-24">Ukuran</th>
                    <th className="px-4 py-3 text-sm font-semibold text-center w-24">Aksi</th>
                  </tr>
                </thead>
                <tbody className="divide-y divide-gray-100">
                  {currentItems.map((item) => (
                    <tr key={item.id} className="hover:bg-gray-50 transition-colors duration-200">
                      <td className="px-4 py-3 whitespace-nowrap text-center">{item.no}</td>
                      <td className="px-4 py-3">{item.nama_lahan}</td>
                      <td className="px-4 py-3 whitespace-nowrap">{item.ukuranLahan}</td>
                      <td className="px-4 py-3 text-center">
                        <button
                          onClick={() => handleDetail(item.id)}
                          className="inline-flex items-center px-2.5 py-1.5 bg-emerald-500 text-white rounded-lg hover:bg-emerald-600 transition-all duration-300 text-sm font-medium shadow-sm hover:shadow-md"
                        >
                          <Eye className="h-3.5 w-3.5 mr-1" />
                          Detail
                        </button>
                      </td>
                    </tr>
                  ))}
                  {currentItems.length === 0 && (
                    <tr>
                      <td colSpan="4" className="px-4 py-6 text-center text-gray-500">
                        Tidak ada data yang tersedia
                      </td>
                    </tr>
                  )}
                </tbody>
              </table>
            </div>

            {/* Pagination dengan margin bottom */}
            {totalPages > 1 && (
              <div className="flex justify-center items-center gap-2 mt-4 mb-2">
                {[...Array(totalPages)].map((_, index) => (
                  <button
                    key={index}
                    onClick={() => paginate(index + 1)}
                    className={`px-3 py-1 rounded-md text-sm font-medium ${
                      currentPage === index + 1
                        ? 'bg-emerald-500 text-white'
                        : 'bg-gray-100 text-gray-600 hover:bg-gray-200'
                    }`}
                  >
                    {index + 1}
                  </button>
                ))}
              </div>
            )}
          </div>
        </div>
      </div>

      {/* Bottom Navigation dengan background dan border */}
      <div className="fixed bottom-0 left-0 right-0 z-50 bg-white border-t border-gray-200">
        <BottomNavigationFavoritesHighlighted />
      </div>
    </div>
  );
};

export default History;
