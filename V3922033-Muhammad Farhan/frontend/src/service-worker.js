const CACHE_NAME = 'agrinutri-cache-v1';

// Assets yang akan di-cache saat instalasi
const urlsToCache = [
  '/',
  '/index.html',
  '/manifest.json',
  '/AppImages/android/android-launchericon-48-48.png',
  '/AppImages/android/android-launchericon-72-72.png',
  '/AppImages/android/android-launchericon-96-96.png',
  '/AppImages/android/android-launchericon-144-144.png',
  '/AppImages/android/android-launchericon-192-192.png',
  '/AppImages/android/android-launchericon-512-512.png'
];

self.addEventListener('install', (event) => {
  event.waitUntil(
    caches.open(CACHE_NAME)
      .then((cache) => {
        return cache.addAll(urlsToCache);
      })
  );
});

self.addEventListener('fetch', (event) => {
  // Strategi Network First untuk API calls
  if (event.request.url.includes('agrinutriiot.tifpsdku.com/api')) {
    event.respondWith(
      fetch(event.request)
        .then((response) => {
          const responseClone = response.clone();
          caches.open(CACHE_NAME)
            .then((cache) => {
              cache.put(event.request, responseClone);
            });
          return response;
        })
        .catch(() => {
          return caches.match(event.request);
        })
    );
  }
  
  // Strategi Cache First untuk assets statis
  else {
    event.respondWith(
      caches.match(event.request)
        .then((response) => {
          return response || fetch(event.request);
        })
    );
  }
});

// Cleanup cache lama
self.addEventListener('activate', (event) => {
  event.waitUntil(
    caches.keys().then((cacheNames) => {
      return Promise.all(
        cacheNames.map((cacheName) => {
          if (cacheName !== CACHE_NAME) {
            return caches.delete(cacheName);
          }
        })
      );
    })
  );
}); 