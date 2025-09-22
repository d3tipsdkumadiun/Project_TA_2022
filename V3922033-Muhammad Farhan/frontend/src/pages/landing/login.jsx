import React, { useState } from "react";
import axios from "axios";
import { useNavigate } from "react-router-dom"; // Import useNavigate

function LoginPage() {
  const navigate = useNavigate(); // Create navigate function using useNavigate
  const [formData, setFormData] = useState({
    email: "",
    password: "",
  });

  const [error, setError] = useState(""); // To store error messages
  const [loading, setLoading] = useState(false); // To handle loading state

  // Handle input changes
  const handleInputChange = (e) => {
    const { name, value } = e.target;
    setFormData({
      ...formData,
      [name]: value,
    });
  };

  // Handle form submission
  const handleSubmit = async (e) => {
    e.preventDefault();
    setLoading(true);
    setError(""); // Clear previous errors

    try {
      // Send login request to backend
      const response = await axios.post(
        "https://agrinutriiot.tifpsdku.com/api/auth/login",
        formData
      );

      if (response.status === 200) {
        // Cek apakah token ada dalam response
        const token = response.data.data.token;

        if (token) {
          // Store the token and user data in localStorage
          localStorage.setItem("token", token); // Save token to localStorage
          localStorage.setItem("user", JSON.stringify(response.data.data.user)); // Save user data

          // Log the token and user data to check if everything is working fine
          console.log("Token:", localStorage.getItem("token"));
          console.log("User data:", JSON.parse(localStorage.getItem("user")));

          // Redirect to dashboard page after successful login
          navigate("/"); // Redirect using navigate
        } else {
          setError("Login gagal, token tidak ditemukan.");
        }
      }
    } catch (err) {
      // If login fails, display error message
      if (err.response && err.response.data.message) {
        setError(err.response.data.message); // Show the error message from the backend
      } else {
        setError("Terjadi kesalahan. Silakan coba lagi."); // Generic error message
      }
      console.error(err);
    } finally {
      setLoading(false); // Set loading state to false after the request
    }
  };

  return (
    <div className="min-h-screen flex items-center justify-center bg-gradient-to-b from-emerald-500 to-emerald-600 px-4">
      <div className="bg-white/95 backdrop-blur-sm shadow-xl rounded-2xl p-8 w-full max-w-md">
        <div className="text-center mb-8">
          <h2 className="text-3xl font-bold text-gray-800 mb-2">
            Selamat Datang
          </h2>
          <p className="text-gray-600">
            Masukkan email dan password Anda untuk mengakses dashboard
          </p>
        </div>

        {/* Display error message if login fails */}
        {error && (
          <div className="mb-6 p-4 bg-red-50 border-l-4 border-red-500 text-red-700 text-sm rounded">
            <p>{error}</p>
          </div>
        )}

        <form className="space-y-6" onSubmit={handleSubmit}>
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
              className="w-full px-4 py-3 rounded-xl border border-gray-300 focus:ring-2 focus:ring-emerald-500 focus:border-emerald-500 transition-all duration-200 placeholder:text-gray-400"
              required
            />
          </div>

          {/* Password */}
          <div>
            <div className="flex justify-between items-center mb-1">
              <label
                htmlFor="password"
                className="block text-sm font-medium text-gray-700"
              >
                Password
              </label>
              <a
                href="#"
                className="text-sm text-emerald-600 hover:text-emerald-700 font-medium"
              >
                Lupa password?
              </a>
            </div>
            <input
              type="password"
              id="password"
              name="password"
              value={formData.password}
              onChange={handleInputChange}
              placeholder="Masukkan password Anda"
              className="w-full px-4 py-3 rounded-xl border border-gray-300 focus:ring-2 focus:ring-emerald-500 focus:border-emerald-500 transition-all duration-200 placeholder:text-gray-400"
              required
            />
          </div>

          {/* Submit Button */}
          <button
            type="submit"
            className="w-full bg-emerald-500 text-white py-3 px-4 rounded-xl font-medium hover:bg-emerald-600 focus:outline-none focus:ring-2 focus:ring-emerald-500 focus:ring-offset-2 transition-all duration-200 shadow-lg hover:shadow-xl disabled:opacity-50 disabled:cursor-not-allowed"
            disabled={loading}
          >
            {loading ? "Sedang Masuk..." : "Masuk"}
          </button>
        </form>

        <div className="mt-8 flex items-center justify-between">
          <div className="border-t flex-grow border-gray-200"></div>
          <p className="text-sm text-gray-500 px-4">atau masuk dengan</p>
          <div className="border-t flex-grow border-gray-200"></div>
        </div>

        {/* Social Login Buttons */}
        <div className="mt-6 grid grid-cols-2 gap-4">
          <button
            type="button"
            className="flex items-center justify-center space-x-2 px-4 py-3 border border-gray-300 rounded-xl text-gray-700 hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-emerald-500 focus:ring-offset-2 transition-all duration-200"
          >
            <img
              src="https://pluspng.com/img-png/google-logo-png-open-2000.png"
              alt="Google"
              className="h-5 w-5"
            />
            <span className="text-sm font-medium">Google</span>
          </button>

          <button
            type="button"
            className="flex items-center justify-center space-x-2 px-4 py-3 border border-gray-300 rounded-xl text-gray-700 hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-emerald-500 focus:ring-offset-2 transition-all duration-200"
          >
            <img
              src="https://upload.wikimedia.org/wikipedia/commons/5/51/Facebook_f_logo_%282019%29.svg"
              alt="Facebook"
              className="h-5 w-5"
            />
            <span className="text-sm font-medium">Facebook</span>
          </button>
        </div>

        <p className="text-center text-gray-600 mt-8">
          Belum punya akun?{" "}
          <a
            href="/register"
            className="text-emerald-600 hover:text-emerald-700 font-medium"
          >
            Daftar Sekarang
          </a>
        </p>
      </div>
    </div>
  );
}

export default LoginPage;
