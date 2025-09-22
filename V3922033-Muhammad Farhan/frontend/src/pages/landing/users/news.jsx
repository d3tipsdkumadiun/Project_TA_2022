import React from "react";
import { useNavigate } from "react-router-dom";
import { Home, ChevronRight } from "lucide-react";
import BottomNavigationSearchHighlighted from "../../../components/users-component/bottombar/bottombar-analisis";

const NewsPage = () => {
  const navigate = useNavigate();

  // Contoh data berita (nanti bisa diganti dengan data dari API)
  const newsData = [
    {
      id: 1,
      title: "Tips Bertani Modern",
      image: "https://images.unsplash.com/photo-1592982537447-7440770cbfc9?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60",
      date: "20 Maret 2024",
      author: "AgriNutri Team",
      excerpt: "Pelajari cara bertani modern dengan teknologi terkini untuk hasil panen yang lebih baik..."
    },
    {
      id: 2,
      title: "Panduan Pemupukan",
      image: "https://images.unsplash.com/photo-1592982537447-7440770cbfc9?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60",
      date: "19 Maret 2024",
      author: "AgriNutri Team",
      excerpt: "Cara tepat dalam memberikan pupuk untuk tanaman Anda..."
    },
    // Tambahkan berita lainnya di sini
  ];

  const handleReadMore = (id) => {
    navigate(`/news/${id}`);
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
          </div>
          <h1 className="text-2xl font-bold text-white">Berita Pertanian</h1>
        </div>

        {/* News Content */}
        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
          {newsData.map((news) => (
            <div
              key={news.id}
              className="bg-white rounded-xl shadow-lg overflow-hidden border border-gray-100 transform transition-all duration-300 hover:scale-105 hover:-translate-y-1 hover:shadow-2xl"
            >
              <div className="relative">
                <img
                  src={news.image}
                  alt={news.title}
                  className="w-full h-48 object-cover rounded-t-2xl"
                />
                {/* Overlay gradient dan info */}
                <div className="absolute bottom-0 left-0 w-full bg-gradient-to-t from-black/80 to-transparent px-4 py-3 rounded-b-xl">
                  <h2 className="text-lg font-bold text-white mb-0.5 drop-shadow-md">
                    {news.title}
                  </h2>
                  <div className="flex items-center justify-between">
                    <span className="text-gray-200 text-xs">{news.date}</span>
                    <span className="text-gray-300 text-xs italic">{news.author}</span>
                  </div>
                </div>
              </div>
              <div className="p-4 pt-3">
                <p className="text-gray-600 mb-4 text-sm">{news.excerpt}</p>
                <button 
                  onClick={() => handleReadMore(news.id)}
                  className="w-full bg-emerald-500 text-white font-bold px-4 py-2 rounded-xl hover:bg-emerald-600 focus:outline-none focus:ring-2 focus:ring-emerald-300 focus:ring-offset-2 transition-colors duration-300"
                >
                  Baca Selengkapnya
                </button>
              </div>
            </div>
          ))}
        </div>
      </div>

      {/* Bottom Navigation */}
      <div className="fixed bottom-0 left-0 right-0 z-50">
        <BottomNavigationSearchHighlighted />
      </div>
    </div>
  );
};

export default NewsPage; 