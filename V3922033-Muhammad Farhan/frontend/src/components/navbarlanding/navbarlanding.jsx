import React, { useState } from "react";
import { Menu, X } from "lucide-react";

const NavbarLanding = () => {
  const [isMenuOpen, setIsMenuOpen] = useState(false);

  return (
    <nav className="bg-emerald-500 fixed w-full top-0 z-50">
      <div className="container mx-auto px-4">
        <div className="flex justify-between items-center h-16">
          {/* Logo */}
          <div className="flex items-center">
            <a href="/" className="text-2xl font-bold text-white">
              AgrinutriioT
            </a>
          </div>

          {/* Desktop Menu */}
          <div className="hidden lg:flex items-center space-x-8">
            <a 
              href="#" 
              className="text-white hover:text-emerald-100 transition-colors font-medium"
            >
              Beranda
            </a>
            <a 
              href="#" 
              className="text-white hover:text-emerald-100 transition-colors font-medium"
            >
              Tentang Kami
            </a>
            <a 
              href="#" 
              className="text-white hover:text-emerald-100 transition-colors font-medium"
            >
              Fitur
            </a>
            <a 
              href="#" 
              className="text-white hover:text-emerald-100 transition-colors font-medium"
            >
              Harga
            </a>
          </div>

          {/* Auth Buttons */}
          <div className="flex items-center">
            <a 
              href="/login" 
              className="hidden md:block text-white hover:text-emerald-100 transition-colors font-medium mr-4"
            >
              Masuk
            </a>
            <a
              href="/register"
              className="hidden md:block bg-white text-emerald-500 px-6 py-2 rounded-full font-medium hover:bg-emerald-50 transition-colors shadow-sm"
            >
              Daftar
            </a>
            
            {/* Mobile Menu Button */}
            <button 
              className="lg:hidden text-white hover:text-emerald-100 p-2"
              onClick={() => setIsMenuOpen(!isMenuOpen)}
            >
              {isMenuOpen ? <X className="w-6 h-6" /> : <Menu className="w-6 h-6" />}
            </button>
          </div>
        </div>

        {/* Mobile Menu */}
        {isMenuOpen && (
          <div className="lg:hidden bg-emerald-500 py-4">
            <div className="flex flex-col space-y-2">
              <a 
                href="#" 
                className="text-white hover:bg-emerald-600 transition-all duration-200 font-medium py-3 px-4 rounded-lg mx-2"
              >
                Beranda
              </a>
              <a 
                href="#" 
                className="text-white hover:bg-emerald-600 transition-all duration-200 font-medium py-3 px-4 rounded-lg mx-2"
              >
                Tentang Kami
              </a>
              <a 
                href="#" 
                className="text-white hover:bg-emerald-600 transition-all duration-200 font-medium py-3 px-4 rounded-lg mx-2"
              >
                Fitur
              </a>
              <a 
                href="#" 
                className="text-white hover:bg-emerald-600 transition-all duration-200 font-medium py-3 px-4 rounded-lg mx-2"
              >
                Harga
              </a>
              <div className="flex flex-col space-y-3 px-2 pt-4 mt-2 border-t border-emerald-400">
                <a 
                  href="/login" 
                  className="text-white bg-emerald-600/50 hover:bg-emerald-600 transition-all duration-200 font-medium py-3 px-4 rounded-lg text-center"
                >
                  Masuk
                </a>
                <a
                  href="/register"
                  className="bg-white text-emerald-500 py-3 px-4 rounded-lg font-medium hover:bg-emerald-50 transition-all duration-200 shadow-sm text-center"
                >
                  Daftar
                </a>
              </div>
            </div>
          </div>
        )}
      </div>
    </nav>
  );
};

export default NavbarLanding;