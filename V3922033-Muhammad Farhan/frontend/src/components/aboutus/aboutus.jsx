import React from "react";
import { Leaf, Target, Users } from "lucide-react";

const AboutUS = () => {
  return (
    <div className="py-16">
      <div className="text-center mb-12">
        <h2 className="text-3xl font-bold text-emerald-600 mb-4">Tentang Kami</h2>
        <p className="text-gray-600 max-w-2xl mx-auto">
          AgrinutriioT adalah platform inovatif yang membantu petani modern dalam mengelola pertanian mereka secara lebih efisien dan efektif.
        </p>
      </div>

      <div className="grid grid-cols-1 md:grid-cols-3 gap-8">
        <div className="bg-white p-6 rounded-xl shadow-sm hover:shadow-md transition-all duration-300">
          <div className="flex items-center justify-center mb-4">
            <div className="w-16 h-16 bg-emerald-50 rounded-xl flex items-center justify-center">
              <Leaf className="w-8 h-8 text-emerald-600" />
            </div>
          </div>
          <h3 className="text-xl font-semibold text-center text-gray-800 mb-2">Pertanian Modern</h3>
          <p className="text-gray-600 text-center">
            Menggunakan teknologi terkini untuk meningkatkan hasil pertanian
          </p>
        </div>

        <div className="bg-white p-6 rounded-xl shadow-sm hover:shadow-md transition-all duration-300">
          <div className="flex items-center justify-center mb-4">
            <div className="w-16 h-16 bg-emerald-50 rounded-xl flex items-center justify-center">
              <Target className="w-8 h-8 text-emerald-600" />
            </div>
          </div>
          <h3 className="text-xl font-semibold text-center text-gray-800 mb-2">Solusi Tepat</h3>
          <p className="text-gray-600 text-center">
            Memberikan solusi yang tepat untuk setiap kebutuhan pertanian Anda
          </p>
        </div>

        <div className="bg-white p-6 rounded-xl shadow-sm hover:shadow-md transition-all duration-300">
          <div className="flex items-center justify-center mb-4">
            <div className="w-16 h-16 bg-emerald-50 rounded-xl flex items-center justify-center">
              <Users className="w-8 h-8 text-emerald-600" />
            </div>
          </div>
          <h3 className="text-xl font-semibold text-center text-gray-800 mb-2">Komunitas Petani</h3>
          <p className="text-gray-600 text-center">
            Bergabung dengan komunitas petani modern yang berkembang
          </p>
        </div>
      </div>

      <div className="mt-12 grid grid-cols-1 md:grid-cols-2 gap-8 items-center">
        <div className="bg-white p-6 rounded-xl shadow-sm">
          <img
            src="../../src/assets/petani.png"
            alt="Petani Modern"
            className="w-full rounded-xl"
          />
        </div>
        <div>
          <h3 className="text-2xl font-bold text-emerald-600 mb-4">Apa itu AgrinutriioT?</h3>
          <p className="text-gray-600 mb-4">
            AgrinutriioT adalah platform digital yang dirancang khusus untuk membantu petani modern dalam mengelola pertanian mereka. Dengan fitur-fitur canggih seperti monitoring lahan, prediksi cuaca, dan manajemen pupuk, kami membantu meningkatkan efisiensi dan hasil panen.
          </p>
          <p className="text-gray-600">
            Platform kami menggabungkan teknologi IoT (Internet of Things) dengan pengetahuan pertanian tradisional untuk menciptakan solusi yang efektif dan mudah digunakan.
          </p>
        </div>
      </div>
    </div>
  );
};

export default AboutUS;
