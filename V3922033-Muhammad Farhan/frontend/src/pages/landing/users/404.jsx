import React from "react";
import { Leaf, Home } from "lucide-react";
import { useNavigate } from "react-router-dom";

const NotFound = () => {
  const navigate = useNavigate();
  return (
    <div className="min-h-screen flex flex-col items-center justify-center bg-gradient-to-b from-emerald-400 to-emerald-600 px-4">
      <div className="bg-white/90 rounded-2xl shadow-lg p-8 flex flex-col items-center max-w-md w-full">
        <div className="flex flex-col items-center mb-4">
          <Leaf className="w-16 h-16 text-emerald-500 mb-2" />
          <h1 className="text-5xl font-extrabold text-emerald-600 mb-2">404</h1>
        </div>
        <h2 className="text-2xl font-bold text-gray-800 mb-2 text-center">Halaman Tidak Ditemukan</h2>
        <p className="text-gray-600 text-center mb-6">
          Wah, sepertinya kamu tersesat di ladang yang belum ditanami.<br />
          Halaman yang kamu cari tidak tersedia atau sudah dipindahkan.
        </p>
        <button
          onClick={() => navigate("/")}
          className="flex items-center gap-2 px-6 py-3 bg-emerald-500 text-white font-semibold rounded-xl shadow hover:bg-emerald-600 transition-all"
        >
          <Home className="w-5 h-5" />
          Kembali ke Beranda
        </button>
      </div>
    </div>
  );
};

export default NotFound; 