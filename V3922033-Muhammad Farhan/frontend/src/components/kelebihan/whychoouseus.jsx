import React from 'react';
import { Shield, Zap, BarChart2, Clock, Users, Cloud } from 'lucide-react';

const WhychooseUS = () => {
  const features = [
    {
      icon: <Shield className="w-8 h-8 text-emerald-600" />,
      title: "Keamanan Data",
      description: "Data pertanian Anda aman dan terlindungi dengan sistem keamanan terbaik"
    },
    {
      icon: <Zap className="w-8 h-8 text-emerald-600" />,
      title: "Cepat & Efisien",
      description: "Proses monitoring dan analisis yang cepat untuk pengambilan keputusan tepat waktu"
    },
    {
      icon: <BarChart2 className="w-8 h-8 text-emerald-600" />,
      title: "Analisis Mendalam",
      description: "Analisis data yang komprehensif untuk meningkatkan hasil pertanian"
    },
    {
      icon: <Clock className="w-8 h-8 text-emerald-600" />,
      title: "Real-time Monitoring",
      description: "Pantau kondisi lahan Anda secara real-time dari mana saja"
    },
    {
      icon: <Users className="w-8 h-8 text-emerald-600" />,
      title: "Komunitas Petani",
      description: "Bergabung dengan komunitas petani modern untuk berbagi pengalaman"
    },
    {
      icon: <Cloud className="w-8 h-8 text-emerald-600" />,
      title: "Prediksi Cuaca",
      description: "Informasi cuaca akurat untuk membantu perencanaan pertanian"
    }
  ];

  return (
    <div className="py-16">
      <div className="text-center mb-12">
        <h2 className="text-3xl font-bold text-emerald-600 mb-4">Mengapa Memilih Kami?</h2>
        <p className="text-gray-600 max-w-2xl mx-auto">
          Kami menyediakan solusi lengkap untuk pertanian modern dengan teknologi terkini
        </p>
      </div>

      <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
        {features.map((feature, index) => (
          <div key={index} className="bg-white p-6 rounded-xl shadow-sm hover:shadow-md transition-all duration-300">
            <div className="flex items-center gap-4">
              <div className="w-12 h-12 bg-emerald-50 rounded-xl flex items-center justify-center">
                {feature.icon}
              </div>
              <div>
                <h3 className="text-xl font-semibold text-gray-800">{feature.title}</h3>
                <p className="text-gray-600 mt-1">{feature.description}</p>
              </div>
            </div>
          </div>
        ))}
      </div>

      <div className="mt-12 text-center">
        <a
          href="#"
          className="inline-flex items-center justify-center gap-2 px-6 py-3 bg-emerald-600 text-white rounded-xl font-medium hover:bg-emerald-700 transition-colors duration-300"
        >
          Pelajari Lebih Lanjut
          <svg
            xmlns="http://www.w3.org/2000/svg"
            fill="none"
            viewBox="0 0 24 24"
            strokeWidth={1.5}
            stroke="currentColor"
            className="w-5 h-5"
          >
            <path
              strokeLinecap="round"
              strokeLinejoin="round"
              d="M13.5 4.5L21 12m0 0l-7.5 7.5M21 12H3"
            />
          </svg>
        </a>
      </div>
    </div>
  );
};

export default WhychooseUS;
