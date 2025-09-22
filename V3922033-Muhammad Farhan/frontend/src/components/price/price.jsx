import React from "react";
import { Check } from "lucide-react";

function Price() {
  const plans = [
    {
      title: "Paket Dasar",
      price: "Rp 250.000",
      description: "/ bulan",
      features: [
        "Pemantauan kelembapan tanah",
        "Rekomendasi pemupukan dasar",
        "Laporan data harian",
        "Dukungan via email",
      ],
      popular: false,
    },
    {
      title: "Paket Standar",
      price: "Rp 500.000",
      description: "/ bulan",
      features: [
        "Semua fitur Paket Dasar",
        "Rekomendasi berbasis data historis",
        "Pemantauan suhu dan pH tanah",
        "Dukungan prioritas",
      ],
      popular: true,
    },
    {
      title: "Paket Premium",
      price: "Rp 1.000.000",
      description: "/ bulan",
      features: [
        "Semua fitur Paket Standar",
        "Integrasi perangkat IoT tambahan",
        "Layanan konsultasi agronomis",
        "Pelaporan mingguan terperinci",
      ],
      popular: false,
    },
  ];

  return (
    <div className="py-16">
      <div className="container mx-auto max-w-6xl px-4">
        <div className="text-center mb-12">
          <h2 className="text-3xl font-bold text-emerald-600 mb-4">Paket Harga</h2>
          <p className="text-gray-600 max-w-2xl mx-auto">
            Pilih paket yang sesuai dengan kebutuhan pertanian Anda
          </p>
        </div>

        <div className="grid grid-cols-1 md:grid-cols-3 gap-8">
          {plans.map((plan, index) => (
            <div
              key={index}
              className={`bg-white p-8 rounded-xl shadow-sm hover:shadow-md transition-all duration-300 ${
                plan.popular ? "border-2 border-emerald-500" : ""
              }`}
            >
              {plan.popular && (
                <div className="absolute -top-4 left-1/2 transform -translate-x-1/2">
                  <span className="bg-emerald-500 text-white text-sm font-medium px-4 py-1 rounded-full">
                    Paling Populer
                  </span>
                </div>
              )}
              
              <div className="text-center mb-6">
                <h3 className="text-xl font-semibold text-gray-800 mb-2">{plan.title}</h3>
                <div className="flex items-center justify-center gap-1">
                  <span className="text-3xl font-bold text-emerald-600">{plan.price}</span>
                  <span className="text-gray-500">{plan.description}</span>
                </div>
              </div>

              <ul className="space-y-4 mb-8">
                {plan.features.map((feature, featureIndex) => (
                  <li key={featureIndex} className="flex items-center gap-2">
                    <Check className="w-5 h-5 text-emerald-500" />
                    <span className="text-gray-600">{feature}</span>
                  </li>
                ))}
              </ul>

              <button
                className={`w-full py-3 rounded-xl font-medium transition-colors duration-300 ${
                  plan.popular
                    ? "bg-emerald-600 text-white hover:bg-emerald-700"
                    : "bg-emerald-50 text-emerald-600 hover:bg-emerald-100"
                }`}
              >
                Pilih Paket
              </button>
            </div>
          ))}
        </div>

        <div className="mt-12 text-center">
          <p className="text-gray-600 mb-4">
            Butuh paket khusus? Hubungi kami untuk konsultasi
          </p>
          <a
            href="#"
            className="inline-flex items-center justify-center gap-2 px-6 py-3 bg-emerald-600 text-white rounded-xl font-medium hover:bg-emerald-700 transition-colors duration-300"
          >
            Hubungi Kami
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
    </div>
  );
}

export default Price;
