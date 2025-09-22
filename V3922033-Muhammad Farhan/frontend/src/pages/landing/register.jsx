import React, { useState } from "react";
import axios from "axios";
import { useNavigate } from "react-router-dom";

function RegisterPage() {
  const navigate = useNavigate();
  const [formData, setFormData] = useState({
    email: "",
    password: "",
    name: "",
    role: "user",
  });

  const [error, setError] = useState("");
  const [loading, setLoading] = useState(false);

  const handleInputChange = (e) => {
    const { name, value } = e.target;
    setFormData({
      ...formData,
      [name]: value,
    });
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    setLoading(true);
    setError("");

    try {
      const response = await axios.post("https://agrinutriiot.tifpsdku.com/api/auth/register", {
        email: formData.email,
        password: formData.password,
        name: formData.name,
      });

      if (response.status === 201) {
        alert("Akun berhasil dibuat!");
        navigate("/login");
      }
    } catch (err) {
      if (err.response && err.response.data.message) {
        setError(err.response.data.message);
      } else {
        setError("Terjadi kesalahan saat mendaftar. Silakan coba lagi.");
      }
      console.error(err);
    } finally {
      setLoading(false);
    }
  };

  return (
    <div className="h-screen flex items-center justify-center bg-gradient-to-b from-emerald-500 to-emerald-600 px-4">
      <div className="bg-white/95 backdrop-blur-sm shadow-xl rounded-2xl p-6 w-full max-w-md">
        <div className="text-center mb-4">
          <h2 className="text-2xl font-bold text-gray-800 mb-1">
            Buat Akun Baru
          </h2>
          <p className="text-gray-600 text-sm">
            Daftar sekarang dan mulai kelola pertanian Anda dengan lebih baik
          </p>
        </div>

        {error && (
          <div className="mb-4 p-3 bg-red-50 border-l-4 border-red-500 text-red-700 text-sm rounded">
            <p>{error}</p>
          </div>
        )}

        <form className="space-y-4" onSubmit={handleSubmit}>
          {/* Username */}
          <div>
            <label
              htmlFor="name"
              className="block text-sm font-medium text-gray-700 mb-1"
            >
              Nama Pengguna
            </label>
            <input
              type="text"
              id="name"
              name="name"
              value={formData.name}
              onChange={handleInputChange}
              placeholder="Masukkan nama pengguna"
              className="w-full px-3 py-2 rounded-xl border border-gray-300 focus:ring-2 focus:ring-emerald-500 focus:border-emerald-500 transition-all duration-200 placeholder:text-gray-400"
              required
            />
          </div>

          {/* Email */}
          <div>
            <label
              htmlFor="email"
              className="block text-sm font-medium text-gray-700 mb-1"
            >
              Email
            </label>
            <input
              type="email"
              id="email"
              name="email"
              value={formData.email}
              onChange={handleInputChange}
              placeholder="Masukkan email Anda"
              className="w-full px-3 py-2 rounded-xl border border-gray-300 focus:ring-2 focus:ring-emerald-500 focus:border-emerald-500 transition-all duration-200 placeholder:text-gray-400"
              required
            />
          </div>

          {/* Password */}
          <div>
            <label
              htmlFor="password"
              className="block text-sm font-medium text-gray-700 mb-1"
            >
              Password
            </label>
            <input
              type="password"
              id="password"
              name="password"
              value={formData.password}
              onChange={handleInputChange}
              placeholder="Masukkan password Anda"
              className="w-full px-3 py-2 rounded-xl border border-gray-300 focus:ring-2 focus:ring-emerald-500 focus:border-emerald-500 transition-all duration-200 placeholder:text-gray-400"
              required
            />
          </div>

          {/* Terms & Conditions */}
          <div className="flex items-center space-x-2">
            <input
              type="checkbox"
              id="terms"
              required
              className="w-4 h-4 text-emerald-500 border-gray-300 rounded focus:ring-emerald-500"
            />
            <label htmlFor="terms" className="text-sm text-gray-600">
              Saya menyetujui{" "}
              <a href="#" className="text-emerald-600 hover:text-emerald-700 font-medium">
                Syarat & Ketentuan
              </a>{" "}
              yang berlaku
            </label>
          </div>

          {/* Submit Button */}
          <button
            type="submit"
            className="w-full bg-emerald-500 text-white py-2.5 px-4 rounded-xl font-medium hover:bg-emerald-600 focus:outline-none focus:ring-2 focus:ring-emerald-500 focus:ring-offset-2 transition-all duration-200 shadow-lg hover:shadow-xl disabled:opacity-50 disabled:cursor-not-allowed"
            disabled={loading}
          >
            {loading ? "Sedang Mendaftar..." : "Daftar Sekarang"}
          </button>
        </form>

        <div className="mt-4 flex items-center justify-between">
          <div className="border-t flex-grow border-gray-200"></div>
          <p className="text-xs text-gray-500 px-3">atau daftar dengan</p>
          <div className="border-t flex-grow border-gray-200"></div>
        </div>

        {/* Social Register Buttons */}
        <div className="mt-4 grid grid-cols-2 gap-3">
          <button
            type="button"
            className="flex items-center justify-center space-x-2 px-3 py-2 border border-gray-300 rounded-xl text-gray-700 hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-emerald-500 focus:ring-offset-2 transition-all duration-200"
          >
            <img
              src="https://www.google.com/images/branding/googlelogo/2x/googlelogo_color_272x92dp.png"
              alt="Google"
              className="h-4 w-auto"
            />
            <span className="text-sm font-medium">Google</span>
          </button>

          <button
            type="button"
            className="flex items-center justify-center space-x-2 px-3 py-2 border border-gray-300 rounded-xl text-gray-700 hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-emerald-500 focus:ring-offset-2 transition-all duration-200"
          >
            <img
              src="https://upload.wikimedia.org/wikipedia/commons/5/51/Facebook_f_logo_%282019%29.svg"
              alt="Facebook"
              className="h-4 w-4"
            />
            <span className="text-sm font-medium">Facebook</span>
          </button>
        </div>

        <p className="text-center text-gray-600 text-sm mt-4">
          Sudah punya akun?{" "}
          <a
            href="/login"
            className="text-emerald-600 hover:text-emerald-700 font-medium"
          >
            Masuk Sekarang
          </a>
        </p>
      </div>
    </div>
  );
}

export default RegisterPage;
