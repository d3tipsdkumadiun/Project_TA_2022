import React, { useState, useEffect } from "react";
import { Home, ChevronRight, User, Mail, MapPin } from "lucide-react";
import BottomNavigationProfileHighlighted from "../../../components/users-component/bottombar/bottombar-account";

const AccountSettings = () => {
  const [userData, setUserData] = useState(null);
  const [selectedLocation, setSelectedLocation] = useState("");
  const [formData, setFormData] = useState({
    email: '',
    password: '',
    id_alat: '',
  });
  const [alertSuccess, setAlertSuccess] = useState(false);

  useEffect(() => {
    const user = JSON.parse(localStorage.getItem('user'));
    if (!user) {
      window.location.href = '/login';
      return;
    }
    setUserData(user);
    setFormData({
      email: user.email || '',
      password: user.password || '',
      id_alat: user.id_alat || '',
    });
  }, []);

  const handleInputChange = (e) => {
    setFormData({
      ...formData,
      [e.target.id]: e.target.value
    });
  };

  const handleLogout = async () => {
    try {
      const response = await fetch('https://agrinutriiot.tifpsdku.com/api/auth/logout', {
        method: 'POST',
        headers: {
          'Authorization': `Bearer ${localStorage.getItem('token')}`,
          'Content-Type': 'application/json'
        }
      });

      if (response.ok) {
        localStorage.removeItem('token');
        localStorage.removeItem('user');
        window.location.href = '/login';
      }
    } catch (error) {
      console.error('Error logging out:', error);
    }
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    try {
      const user = JSON.parse(localStorage.getItem('user'));
      const userId = user?.id;
      const response = await fetch(`https://agrinutriiot.tifpsdku.com/api/user/update/${userId}`, {
        method: 'PUT',
        headers: {
          'Content-Type': 'application/json',
          'Authorization': `Bearer ${localStorage.getItem('token')}`
        },
        body: JSON.stringify(formData)
      });
      
      if (response.ok) {
        // Ambil data user terbaru
        const updatedUser = await fetch(`https://agrinutriiot.tifpsdku.com/api/user/${userId}`, {
          headers: {
            'Authorization': `Bearer ${localStorage.getItem('token')}`
          }
        });
        const updatedUserData = await updatedUser.json();
        localStorage.setItem('user', JSON.stringify(updatedUserData));
        setUserData(updatedUserData);
        setAlertSuccess(true);
        setTimeout(() => setAlertSuccess(false), 3000);
      }
    } catch (error) {
      console.error('Error updating profile:', error);
    }
  };

  return (
    <div className="min-h-screen bg-gradient-to-b from-emerald-500 to-emerald-600 pb-20">
      <div className="container mx-auto px-4 py-8">
        {/* Header Section */}
        <div className="mb-6">
          <div className="flex items-center gap-2 text-white mb-2">
            <Home className="w-4 h-4" />
            <ChevronRight className="w-4 h-4" />
            <span className="text-sm">Pengaturan Akun</span>
          </div>
          <h1 className="text-2xl font-bold text-white">Pengaturan Akun</h1>
        </div>

        <div className="grid grid-cols-1 lg:grid-cols-3 gap-6">
          {/* Profile Card */}
          <div className="bg-white/95 backdrop-blur-sm shadow-lg rounded-xl p-6">
            <div className="flex flex-col items-center">
              <img
                src={`https://ui-avatars.com/api/?name=${userData?.nama_pengguna || 'User'}&background=random`}
                alt="Profile"
                className="rounded-full w-24 h-24 mb-4 shadow-lg border-4 border-emerald-100"
              />
              <h2 className="text-lg font-semibold text-gray-800">
                {userData?.nama_pengguna || 'Loading...'}
              </h2>
              <p className="text-sm text-gray-500 mb-6">{userData?.role || 'User'}</p>
            </div>
            
            <div className="space-y-4">
              <div className="flex items-center gap-3 text-gray-600">
                <User className="w-4 h-4 text-emerald-500" />
                <div>
                  <p className="text-sm font-medium">Username</p>
                  <p className="text-sm text-gray-400">{userData?.nama_pengguna || 'Loading...'}</p>
                </div>
              </div>
              
              <div className="flex items-center gap-3 text-gray-600">
                <Mail className="w-4 h-4 text-emerald-500" />
                <div>
                  <p className="text-sm font-medium">Email</p>
                  <p className="text-sm text-gray-400">{userData?.email || 'Loading...'}</p>
                </div>
              </div>
              
              <div className="flex items-center gap-3 text-gray-600">
                <MapPin className="w-4 h-4 text-emerald-500" />
                <div>
                  <p className="text-sm font-medium">Lokasi</p>
                  <p className="text-sm text-gray-400">{userData?.alamat || 'Belum diatur'}</p>
                </div>
              </div>
            </div>
          </div>

          {/* Form Card */}
          <div className="lg:col-span-2 bg-white/95 backdrop-blur-sm shadow-lg rounded-xl p-6">
            <h3 className="text-xl font-bold text-gray-800 mb-6">
              Informasi Personal
            </h3>
            {alertSuccess && (
              <div className="mb-4 p-3 bg-emerald-100 border border-emerald-300 text-emerald-800 rounded-xl text-center font-medium">
                Data akun berhasil diperbarui!
              </div>
            )}
            
            <form className="space-y-6" onSubmit={handleSubmit}>
              <div className="grid grid-cols-1 md:grid-cols-2 gap-6">
                <div>
                  <label htmlFor="email" className="block text-sm font-medium text-gray-700 mb-2">
                    Email
                  </label>
                  <input
                    type="email"
                    id="email"
                    value={formData.email}
                    onChange={handleInputChange}
                    placeholder="Masukkan email Anda"
                    className="w-full p-3 border border-gray-300 rounded-xl focus:ring-2 focus:ring-emerald-500 focus:border-emerald-500 transition-all duration-200"
                    autoComplete="email"
                  />
                </div>
                <div>
                  <label htmlFor="password" className="block text-sm font-medium text-gray-700 mb-2">
                    Password
                  </label>
                  <input
                    type="password"
                    id="password"
                    value={formData.password}
                    onChange={handleInputChange}
                    placeholder="Masukkan password baru"
                    className="w-full p-3 border border-gray-300 rounded-xl focus:ring-2 focus:ring-emerald-500 focus:border-emerald-500 transition-all duration-200"
                    autoComplete="new-password"
                  />
                </div>
                <div>
                  <label htmlFor="id_alat" className="block text-sm font-medium text-gray-700 mb-2">
                    ID Alat
                  </label>
                  <input
                    type="text"
                    id="id_alat"
                    value={formData.id_alat}
                    onChange={handleInputChange}
                    placeholder="Masukkan ID alat"
                    className="w-full p-3 border border-gray-300 rounded-xl focus:ring-2 focus:ring-emerald-500 focus:border-emerald-500 transition-all duration-200"
                  />
                </div>
              </div>
              <div className="flex justify-between">
                <button
                  type="submit"
                  className="px-6 py-2.5 bg-emerald-600 text-white rounded-xl font-medium hover:bg-emerald-700 focus:outline-none focus:ring-2 focus:ring-emerald-500 focus:ring-offset-2 transition-colors duration-300 shadow-lg hover:shadow-xl"
                >
                  Simpan Perubahan
                </button>
                <button
                  type="button"
                  onClick={handleLogout}
                  className="px-6 py-2.5 bg-red-500 text-white rounded-xl font-medium hover:bg-red-600 focus:outline-none focus:ring-2 focus:ring-red-500 focus:ring-offset-2 transition-colors duration-300 shadow-lg hover:shadow-xl"
                >
                  Keluar
                </button>
              </div>
            </form>
          </div>
        </div>
      </div>
      <BottomNavigationProfileHighlighted />
    </div>
  );
};

export default AccountSettings;