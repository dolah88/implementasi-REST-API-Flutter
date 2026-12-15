# Tugas Praktikum Mobile Programming 2026 - REST API Flutter

Aplikasi Flutter yang terhubung dengan beberapa layanan REST API publik menggunakan paket `http` dan `FutureBuilder`.

## Fitur & Endpoint API
1. **Katalog Produk:** `GET https://dummyjson.com`
2. **Daftar Artikel:** `GET https://typicode.com`
3. **Informasi Cuaca:** `GET https://open-meteo.com`
4. **Kirim Data (POST):** `POST https://typicode.com`
5. **Tugas Mandiri (Direktori Pengguna):** `GET https://randomuser.me`

## Arsitektur Kode
- `lib/models/` : Model data Dart (`Product`, `Post`, `UserProfile`) untuk parsing JSON.
- `lib/services/` : Pemanggilan HTTP, penanganan timeout, dan validasi status code.
- `lib/screens/` : Tampilan UI yang menangani 4 kondisi (`Loading`, `Error + Retry`, `Empty`, `Success`), pencarian, *pull-to-refresh*, serta halaman detail.

