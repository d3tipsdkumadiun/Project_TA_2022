import React from "react";
import { Home, Search, History, User } from "lucide-react";

function BottomNavigationFavoritesHighlighted() {
  return (
    <div className="fixed bottom-0 left-0 w-full bg-white border-t border-gray-200">
      <div className="flex justify-around items-center h-10">
        {/* Home Icon */}
        <a href="/" className="flex flex-col items-center">
          <Home className="h-5 w-5 text-gray-400" />
        </a>

        {/* Search Icon */}
        <a href="/analisis-alat" className="flex flex-col items-center">
          <Search className="h-5 w-5 text-gray-400" />
        </a>

        {/* Favorites Icon (Highlighted) */}
        <a href="/history" className="flex flex-col items-center">
          <History className="h-5 w-5 text-teal-500" />
        </a>

        {/* Profile Icon */}
        <a href="/accountsettings" className="flex flex-col items-center">
          <User className="h-5 w-5 text-gray-400" />
        </a>
      </div>
    </div>
  );
}

export default BottomNavigationFavoritesHighlighted;
