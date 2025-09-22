import React from "react";
import { BrowserRouter as Router, Routes, Route } from "react-router-dom";
import LandingPage from "./pages/landing/landing";
import LoginPage from "./pages/landing/login";
import RegisterPage from "./pages/landing/register";
import DashboardUser from "./pages/landing/users/dashboard";
import AnalisisAlat from "./pages/landing/users/analisis-alat";
import History from "./pages/landing/users/history";
import AccountSettings from "./pages/landing/users/accountsettings";
import Hasilanalisaalat from "./pages/landing/users/hasilanalisaalat";
import Hasilanalisalahan from "./pages/landing/users/hasilanalisalahan";
import Dashboard2 from "./pages/landing/users/dashboard2";
import Cuaca from "./pages/landing/users/cuaca";
import DataLahan from "./pages/landing/users/data-lahan";
import PWAInstallPrompt from './components/PWAInstallPrompt';
import NotFound from "./pages/landing/users/404";
import NewsPage from "./pages/landing/users/news";
import NewsDetail from "./pages/landing/users/news-detail";
import StoreList from "./pages/landing/users/store-list";


function App() {
  return (
    <Router>
      <div>
        <Routes>
          {/* Landing (non login) */}
          <Route path="/home" element={<LandingPage />} />
          <Route path="/login" element={<LoginPage />} />
          <Route path="/register" element={<RegisterPage />} />
          <Route path="*" element={<NotFound />} />

          {/* Users */}
          <Route path="/dashboard2" element={<DashboardUser />} />
          <Route path="/" element={<Dashboard2 />} />
          <Route path="/analisis-alat" element={<AnalisisAlat />} />
          <Route path="/history" element={<History />} />
          <Route path="/accountsettings" element={<AccountSettings />} />
          <Route path="/hasilanalisaalat" element={<Hasilanalisaalat/>} />
          <Route path="/news" element={<NewsPage />} />
          <Route path="/news/:id" element={<NewsDetail />} />
          <Route path="/store" element={<StoreList />} />
          
          {/* <Route path="/hasilanalisalahan" element={<Hasilanalisalahan/>} /> */}
          <Route path="/hasilanalisalahan/:id" element={<Hasilanalisalahan />} />
          <Route path="/hasilanalisaalat/:id" element={<Hasilanalisaalat />} />
          <Route path="/cuaca" element={<Cuaca />} />
          <Route path="/data-lahan" element={<DataLahan />} />
          
        </Routes>
      </div>
      <PWAInstallPrompt />
    </Router>
  );
}

export default App;
