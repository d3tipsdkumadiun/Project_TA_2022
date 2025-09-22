import React from "react";
import bgImage from "../../assets/bg-hero.png";

const Hero = () => {
  return (
    <section className="relative min-h-screen flex items-center justify-center -mx-4 md:-mx-8 lg:-mx-16">
      {/* Background Image */}
      <div 
        className="absolute inset-0 z-0 w-screen"
        style={{
          backgroundImage: `url(${bgImage})`,
          backgroundSize: 'cover',
          backgroundPosition: 'center',
          backgroundRepeat: 'no-repeat',
          width: '100vw',
          left: '50%',
          right: '50%',
          marginLeft: '-50vw',
          marginRight: '-50vw',
          position: 'absolute'
        }}
      />

      {/* Overlay */}
      <div 
        className="absolute inset-0 z-10 w-screen"
        style={{
          width: '100vw',
          left: '50%',
          right: '50%',
          marginLeft: '-50vw',
          marginRight: '-50vw',
          position: 'absolute',
          background: 'linear-gradient(to bottom, rgba(0,0,0,0.5), rgba(0,0,0,0.3))'
        }}
      />

      {/* Content */}
      <div className="relative z-20 text-center px-4 max-w-5xl mx-auto">
        <p className="text-emerald-400 font-medium text-lg mb-4">
          Welcome To AgrinutriioT
        </p>
        <h1 className="text-5xl md:text-7xl font-bold text-white mb-8 leading-tight">
          Nutrisi Terbaik dari Alam Untuk
          <br />
          Masa Depan Sehat
        </h1>
        <a
          href="/register"
          className="inline-flex items-center justify-center px-8 py-4 bg-emerald-500 text-white rounded-full font-medium hover:bg-emerald-600 transition-all duration-300 shadow-lg hover:shadow-xl"
        >
          Get started for free
          <svg
            xmlns="http://www.w3.org/2000/svg"
            fill="none"
            viewBox="0 0 24 24"
            strokeWidth={2}
            stroke="currentColor"
            className="w-5 h-5 ml-2"
          >
            <path
              strokeLinecap="round"
              strokeLinejoin="round"
              d="M13.5 4.5L21 12m0 0l-7.5 7.5M21 12H3"
            />
          </svg>
        </a>
      </div>
    </section>
  );
};

export default Hero;