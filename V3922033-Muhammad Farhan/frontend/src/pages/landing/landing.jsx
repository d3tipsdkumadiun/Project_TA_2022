import React from 'react';
import Hero from '../../components/hero/hero';
import NavbarLanding from '../../components/navbarlanding/navbarlanding';
import AboutUS from '../../components/aboutus/aboutus';
import WhychooseUS from '../../components/kelebihan/whychoouseus';
import ClientReviews from '../../components/clientreviews/clientreviews';
import Price from '../../components/price/price';
import Footer from '../../components/footer/footer';
import './users/css/landing.css';

const LandingPage = () => {
  return (
    <div className="min-h-screen overflow-hidden">
      <NavbarLanding />
      <div className="bg-gradient-to-b from-emerald-500 to-emerald-600 pt-16">
        <Hero />
        <div className="bg-gray-50 min-h-screen rounded-t-3xl">
          <div className="container mx-auto px-4">
            <AboutUS />
            <WhychooseUS />
            <ClientReviews />
            <Price />
          </div>
        </div>
      </div>
      <Footer />
    </div>
  );
};

export default LandingPage;