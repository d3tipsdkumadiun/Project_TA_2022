import React from "react";
import { useParams } from "react-router-dom";
import { Home, ChevronRight } from "lucide-react";
import BottomNavigationSearchHighlighted from "../../../components/users-component/bottombar/bottombar-analisis";

const NewsDetail = () => {
  const { id } = useParams();

  // Contoh data berita (nanti bisa diganti dengan data dari API)
  const newsDetail = {
    id: 1,
    title: "Tips Bertani Modern",
    image: "https://images.unsplash.com/photo-1592982537447-7440770cbfc9?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60",
    date: "20 Maret 2024",
    author: "AgriNutri Team",
    content: `
      <p class="mb-4 text-gray-700">Bertani modern adalah praktik pertanian yang menggunakan teknologi dan metode terkini untuk meningkatkan efisiensi dan hasil panen. Berikut adalah beberapa tips untuk memulai bertani modern:</p>
      
      <h3 class="text-xl font-semibold mb-2 text-gray-800">1. Gunakan Teknologi IoT</h3>
      <p class="mb-4 text-gray-700">Sensor IoT dapat membantu memantau kelembaban tanah, suhu, dan kondisi tanaman secara real-time. Data ini dapat membantu Anda membuat keputusan yang lebih baik dalam perawatan tanaman.</p>
      
      <h3 class="text-xl font-semibold mb-2 text-gray-800">2. Sistem Irigasi Otomatis</h3>
      <p class="mb-4 text-gray-700">Implementasikan sistem irigasi otomatis yang dapat mengatur jumlah air yang tepat sesuai kebutuhan tanaman. Ini akan menghemat air dan memastikan tanaman mendapatkan pasokan air yang optimal.</p>
      
      <h3 class="text-xl font-semibold mb-2 text-gray-800">3. Pemupukan Presisi</h3>
      <p class="mb-4 text-gray-700">Gunakan teknologi pemupukan presisi untuk memberikan jumlah pupuk yang tepat pada setiap tanaman. Ini akan mengoptimalkan pertumbuhan dan mengurangi limbah pupuk.</p>
    `
  };

  return (
    <div className="min-h-screen bg-gradient-to-b from-emerald-500 to-emerald-600 pb-16">
      <div className="container mx-auto px-4 py-8">
        {/* Header Section */}
        <div className="mb-6">
          <div className="flex items-center gap-2 text-white mb-2">
            <Home className="w-4 h-4" />
            <ChevronRight className="w-4 h-4" />
            <span className="text-sm">Berita</span>
            <ChevronRight className="w-4 h-4" />
            <span className="text-sm">Detail</span>
          </div>
          <h1 className="text-2xl font-bold text-white">Detail Berita</h1>
        </div>

        {/* News Detail Content */}
        <div className="bg-white rounded-xl shadow-lg overflow-hidden">
          <img
            src={newsDetail.image}
            alt={newsDetail.title}
            className="w-full h-64 object-cover rounded-t-2xl"
          />
          <div className="p-6">
            <h1 className="text-2xl font-bold text-gray-800 mb-2">
              {newsDetail.title}
            </h1>
            <div className="flex items-center text-gray-500 text-sm mb-4">
              <span className="mr-4">{newsDetail.date}</span>
              <span className="italic">Oleh: {newsDetail.author}</span>
            </div>
            <div 
              className="prose max-w-none"
              dangerouslySetInnerHTML={{ __html: newsDetail.content }}
            />
            <div className="mt-6 flex justify-between items-center">
              <button 
                onClick={() => window.history.back()}
                className="bg-gray-600 text-white px-6 py-2 rounded-xl font-medium hover:bg-gray-700 focus:outline-none focus:ring-2 focus:ring-gray-500 focus:ring-offset-2 transition-colors duration-300"
              >
                Kembali
              </button>
              <button className="bg-emerald-600 text-white px-6 py-2 rounded-xl font-medium hover:bg-emerald-700 focus:outline-none focus:ring-2 focus:ring-emerald-500 focus:ring-offset-2 transition-colors duration-300">
                Bagikan
              </button>
            </div>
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

export default NewsDetail; 