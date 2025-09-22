import React from "react";
import { MapPin, Mail, Phone, Facebook, Twitter, Instagram } from "lucide-react";

function Footer() {
  return (
    <footer className="bg-emerald-500 mt-16 w-full">
      <div className="container mx-auto px-4 py-16">
        <div className="grid grid-cols-1 md:grid-cols-4 gap-8 mb-8">
          <div>
            <h3 className="text-2xl font-bold text-white mb-4">AgrinutriioT</h3>
            <p className="text-white/90">
              Solusi pintar untuk pertanian modern dengan teknologi IoT
            </p>
          </div>

          <div>
            <h4 className="text-lg font-semibold text-white mb-4">Tautan Cepat</h4>
            <ul className="space-y-3">
              <li>
                <a href="#" className="text-white/90 hover:text-white transition-colors">
                  Beranda
                </a>
              </li>
              <li>
                <a href="#" className="text-white/90 hover:text-white transition-colors">
                  Tentang Kami
                </a>
              </li>
              <li>
                <a href="#" className="text-white/90 hover:text-white transition-colors">
                  Fitur
                </a>
              </li>
              <li>
                <a href="#" className="text-white/90 hover:text-white transition-colors">
                  Harga
                </a>
              </li>
            </ul>
          </div>

          <div>
            <h4 className="text-lg font-semibold text-white mb-4">Kontak</h4>
            <ul className="space-y-3">
              <li className="flex items-center gap-3">
                <MapPin className="w-5 h-5 text-white" />
                <span className="text-white/90">Jl. Pertanian No. 123, Jakarta</span>
                </li>
              <li className="flex items-center gap-3">
                <Mail className="w-5 h-5 text-white" />
                <span className="text-white/90">info@agrinutriiot.com</span>
                </li>
              <li className="flex items-center gap-3">
                <Phone className="w-5 h-5 text-white" />
                <span className="text-white/90">+62 123 4567 890</span>
                </li>
              </ul>
            </div>

          <div>
            <h4 className="text-lg font-semibold text-white mb-4">Ikuti Kami</h4>
            <div className="flex gap-4">
              <a 
                    href="#"
                className="bg-white/10 p-2 rounded-full hover:bg-white/20 transition-colors"
                aria-label="Facebook"
                  >
                <Facebook className="w-6 h-6 text-white" />
                  </a>
                  <a
                    href="#"
                className="bg-white/10 p-2 rounded-full hover:bg-white/20 transition-colors"
                aria-label="Twitter"
                  >
                <Twitter className="w-6 h-6 text-white" />
                  </a>
                  <a
                    href="#"
                className="bg-white/10 p-2 rounded-full hover:bg-white/20 transition-colors"
                aria-label="Instagram"
              >
                <Instagram className="w-6 h-6 text-white" />
              </a>
            </div>
          </div>
        </div>

        <div className="border-t border-white/10 pt-8">
          <p className="text-center text-white/90">
            © {new Date().getFullYear()} AgrinutriioT. All rights reserved.
          </p>
        </div>
      </div>
    </footer>
  );
}

export default Footer;
