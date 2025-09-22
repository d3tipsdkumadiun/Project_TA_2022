import React from "react";
import { Star } from "lucide-react";

const ClientReviews = () => {
  const testimonials = [
    {
      name: "Budi Santoso",
      role: "Petani Padi",
      image: "https://ui-avatars.com/api/?name=Budi+Santoso&background=random",
      rating: 5,
      comment: "Dengan AgrinutriioT, saya bisa memantau lahan saya dari mana saja. Sangat membantu dalam pengambilan keputusan."
    },
    {
      name: "Siti Rahayu",
      role: "Petani Sayur",
      image: "https://ui-avatars.com/api/?name=Siti+Rahayu&background=random",
      rating: 5,
      comment: "Prediksi cuaca yang akurat membantu saya merencanakan waktu tanam dengan lebih baik. Hasil panen meningkat 30%."
    },
    {
      name: "Ahmad Hidayat",
      role: "Petani Buah",
      image: "https://ui-avatars.com/api/?name=Ahmad+Hidayat&background=random",
      rating: 5,
      comment: "Sistem monitoring yang real-time sangat membantu dalam mengoptimalkan penggunaan pupuk dan air."
    }
  ];

  return (
    <div className="py-16 bg-emerald-50">
      <div className="container mx-auto max-w-6xl px-4">
        <div className="text-center mb-12">
          <h2 className="text-3xl font-bold text-emerald-600 mb-4">Testimoni Klien</h2>
          <p className="text-gray-600 max-w-2xl mx-auto">
            Apa kata mereka tentang pengalaman menggunakan AgrinutriioT
          </p>
        </div>

        <div className="grid grid-cols-1 md:grid-cols-3 gap-6">
          {testimonials.map((testimonial, index) => (
            <div key={index} className="bg-white p-6 rounded-xl shadow-sm hover:shadow-md transition-all duration-300">
              <div className="flex items-center gap-4 mb-4">
                <img
                  src={testimonial.image}
                  alt={testimonial.name}
                  className="w-12 h-12 rounded-full"
                />
                <div>
                  <h3 className="font-semibold text-gray-800">{testimonial.name}</h3>
                  <p className="text-sm text-gray-600">{testimonial.role}</p>
                </div>
              </div>
              
              <div className="flex mb-4">
                {[...Array(testimonial.rating)].map((_, i) => (
                  <Star key={i} className="w-5 h-5 text-yellow-400 fill-current" />
                ))}
              </div>
              
              <p className="text-gray-600">{testimonial.comment}</p>
            </div>
          ))}
        </div>

        <div className="mt-12 text-center">
          <a
            href="#"
            className="inline-flex items-center justify-center gap-2 px-6 py-3 bg-emerald-600 text-white rounded-xl font-medium hover:bg-emerald-700 transition-colors duration-300"
          >
            Lihat Semua Testimoni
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
};

export default ClientReviews;
