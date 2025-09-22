# Agrinutri IoT

## Deskripsi Singkat
Agrinutri IoT adalah aplikasi berbasis web yang membantu petani dan pengguna dalam memantau, menganalisis, dan mengelola lahan pertanian secara digital. Aplikasi ini terintegrasi dengan perangkat IoT (sensor tanah) untuk pengambilan data sensor (NPK, pH, dsb), serta menyediakan fitur analisis, rekomendasi pemupukan, prakiraan cuaca, dan pengelolaan data lahan secara personal.

## Fitur Utama
- **Autentikasi:** Login, register, pengaturan akun, dan logout.
- **Dashboard:** Ringkasan data lahan, riwayat analisis, dan prakiraan cuaca.
- **Data Lahan:** Manajemen (CRUD) data lahan, termasuk pemilihan lokasi di peta.
- **Riwayat Analisis:** Riwayat analisis tanah yang pernah dilakukan oleh user.
- **Prakiraan Cuaca:** Prakiraan cuaca berdasarkan lokasi lahan atau pencarian kota.
- **Analisis Alat (Sensor IoT):** Pengambilan data sensor dari alat IoT yang terdaftar, serta pengiriman hasil analisis ke backend untuk rekomendasi pemupukan.
- **Hasil Analisa Alat:** Menampilkan hasil analisis dan rekomendasi pemupukan (dosis, estimasi biaya, dan catatan).
- **PWA:** Aplikasi dapat diinstal di perangkat mobile (Progressive Web App).

## Teknologi
- **Frontend:** React, Vite, Tailwind CSS, Leaflet (peta), Axios, PWA (vite-plugin-pwa).
- **Backend:** Laravel 11, Laravel Sanctum (autentikasi), REST API, MySQL.
- **IoT:** Integrasi data sensor tanah (NPK, pH, dsb) untuk analisis dan rekomendasi pemupukan.

## Cara Instalasi & Menjalankan
### Frontend
1. Masuk ke folder frontend:
   ```bash
   cd frontend
   ```
2. Install dependencies:
   ```bash
   npm install
   ```
3. Jalankan aplikasi dalam mode development:
   ```bash
   npm run dev
   ```
   (Aplikasi akan berjalan di http://localhost:5173)

### Backend
1. Masuk ke folder backend:
   ```bash
   cd backend
   ```
2. Install dependencies (menggunakan Composer):
   ```bash
   composer install
   ```
3. Salin file .env.example menjadi .env dan atur koneksi database:
   ```bash
   cp .env.example .env
   ```
   (Edit file .env, sesuaikan DB_DATABASE, DB_USERNAME, DB_PASSWORD, dsb.)
4. Generate application key:
   ```bash
   php artisan key:generate
   ```
5. Jalankan migrasi database:
   ```bash
   php artisan migrate
   ```
6. Jalankan server Laravel:
   ```bash
   php artisan serve
   ```
   (Backend akan berjalan di http://localhost:8000)

## Struktur Folder
- **frontend/** – Kode aplikasi React (React, Vite, Tailwind, PWA, Leaflet, Axios, dll).
- **backend/** – Kode aplikasi Laravel (API, autentikasi, pengelolaan data lahan, sensor, analisis, dsb).

## Link Tambahan
- **Preview Aplikasi:** [Lihat Preview Agrinutri IoT](https://agrinutriiot.tifpsdku.com/)
- **Video Aplikasi:** [Lihat Video Demo Agrinutri IoT](https://drive.google.com/file/d/17DA8ABTVgCxtJ3uJt4GQ2kfQeKD43MMt/view?usp=sharing)
- **Manual Book:** [Lihat Manual Book](https://drive.google.com/file/d/1Vaco4AsIvBFdVRw9PWkjUsWplhdiXygR/view?usp=sharing)

## Catatan Umum
- Semua fitur yang membutuhkan data user akan otomatis memfilter data berdasarkan user yang login.
- Jika token login expired, user akan diarahkan ke halaman login.
- Setiap request ke backend yang membutuhkan autentikasi akan mengirimkan token di header Authorization.
- Untuk keamanan, jangan pernah membagikan token atau password Anda ke pihak lain.

---

*Dokumentasi ini dibuat berdasarkan analisis kode dan manualbook aplikasi Agrinutri IoT.* 