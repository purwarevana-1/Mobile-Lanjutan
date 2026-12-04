# Mobile API

Aplikasi mobile Flutter untuk login, registrasi, dan dashboard ringkasan booking ruangan. Aplikasi ini terhubung ke backend REST API (Laravel + Sanctum) melalui token Bearer.

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart)
![GetX](https://img.shields.io/badge/State-GetX-8A2BE2)

---

## Daftar Isi

- [Fitur](#fitur)
- [Tech Stack](#tech-stack)
- [Prasyarat](#prasyarat)
- [Instalasi](#instalasi)
- [Konfigurasi Backend API](#konfigurasi-backend-api)
- [Menjalankan Aplikasi](#menjalankan-aplikasi)
- [Build APK](#build-apk)
- [Struktur Project](#struktur-project)
- [Endpoint API yang Dibutuhkan](#endpoint-api-yang-dibutuhkan)
- [Troubleshooting](#troubleshooting)

---

## Fitur

- **Autentikasi** — login dan registrasi akun.
- **Sesi tersimpan** — token disimpan di perangkat (GetStorage), jadi user tetap login saat aplikasi dibuka ulang.
- **Dashboard** — menampilkan total user, total ruangan, total booking, dan ruangan tersedia.
- **Profil** — melihat data user dan logout.
- **Penanganan error** — pesan error yang jelas untuk validasi, koneksi gagal, 401, 429, 5xx, dll.

## Tech Stack

| Komponen         | Library                                              |
| ---------------- | ---------------------------------------------------- |
| Framework        | [Flutter](https://flutter.dev)                       |
| State & routing  | [get](https://pub.dev/packages/get) (GetX)           |
| HTTP client      | `GetConnect` (bawaan GetX)                           |
| Local storage    | [get_storage](https://pub.dev/packages/get_storage)  |

## Prasyarat

Pastikan sudah terpasang:

1. **Flutter SDK** (channel stable) dengan **Dart SDK ≥ 3.13.4**
   Cek dengan:
   ```bash
   flutter --version
   ```
2. **Android Studio** (Android SDK + emulator) atau **Xcode** untuk iOS (khusus macOS).
3. **Git**.
4. **Backend API** yang berjalan di port `8000` (lihat [Endpoint API yang Dibutuhkan](#endpoint-api-yang-dibutuhkan)).

Jalankan `flutter doctor` dan pastikan tidak ada error untuk platform yang ingin kamu pakai.

## Instalasi

```bash
# 1. Clone repository
git clone https://github.com/dickyprmnsdk/mobile-lajutan.git
cd mobile-lajutan

# 2. Install dependencies
flutter pub get
```

## Konfigurasi Backend API

Alamat API diatur di [lib/app/core/constants/api_constants.dart](lib/app/core/constants/api_constants.dart).

Secara default aplikasi otomatis memilih host:

| Platform yang dipakai       | Base URL default               |
| --------------------------- | ------------------------------ |
| Emulator Android            | `http://10.0.2.2:8000/api`     |
| iOS Simulator / Desktop     | `http://localhost:8000/api`    |
| Web                         | `http://localhost:8000/api`    |

> `10.0.2.2` adalah alamat khusus emulator Android untuk mengakses `localhost` komputer kamu.

### Menjalankan di HP fisik (satu jaringan Wi-Fi)

HP fisik tidak bisa mengakses `localhost` komputer. Ubah `_lanHost` menjadi IP lokal komputer kamu:

```dart
static const String? _lanHost = '192.168.1.10'; // ganti dengan IP komputer kamu
```

Cara cek IP komputer:
- **Windows:** `ipconfig` → lihat *IPv4 Address*
- **macOS/Linux:** `ifconfig` atau `ip addr`

Lalu jalankan backend agar bisa diakses dari jaringan, contoh untuk Laravel:

```bash
php artisan serve --host=0.0.0.0 --port=8000
```

Port bisa diubah lewat konstanta `_port` di file yang sama.

## Menjalankan Aplikasi

1. Jalankan backend API terlebih dahulu.
2. Nyalakan emulator atau sambungkan HP (USB debugging aktif).
3. Cek device yang terdeteksi:
   ```bash
   flutter devices
   ```
4. Jalankan aplikasi:
   ```bash
   flutter run
   ```
   Jika ada lebih dari satu device:
   ```bash
   flutter run -d <device_id>
   ```

Di VS Code, kamu juga bisa menekan **F5** (konfigurasi sudah tersedia di `.vscode/launch.json`).

## Build APK

```bash
# APK release
flutter build apk --release

# APK dipecah per arsitektur (ukuran lebih kecil)
flutter build apk --split-per-abi
```

Hasil build ada di `build/app/outputs/flutter-apk/`.

## Struktur Project

```
lib/
├── main.dart                     # Entry point, cek token → arahkan ke login / main
└── app/
    ├── bindings/                 # Dependency injection global (InitialBinding)
    ├── core/
    │   ├── constants/            # Base URL & daftar endpoint API
    │   ├── services/             # StorageService (token & data user)
    │   ├── theme/                # Warna dan tema aplikasi
    │   ├── utils/                # ApiException, snackbar helper
    │   └── widgets/              # Widget reusable (tab bar, monogram, dll)
    ├── data/
    │   ├── models/               # UserModel, DashboardModel
    │   ├── providers/            # ApiProvider (GetConnect + header Bearer)
    │   └── repositories/         # AuthRepository, DashboardRepository
    ├── modules/
    │   ├── auth/                 # Login & Register
    │   ├── main/                 # Halaman utama dengan bottom navigation
    │   ├── home/                 # Dashboard
    │   ├── empty/                # Tab placeholder
    │   └── profile/              # Profil & logout
    └── routes/                   # Definisi route GetX
```

## Endpoint API yang Dibutuhkan

Aplikasi ini membutuhkan backend dengan endpoint berikut (prefix `/api`). Semua request mengirim header `Accept: application/json`; endpoint yang dilindungi memakai `Authorization: Bearer <token>`.

| Method | Endpoint     | Auth | Body                                                                 | Respons sukses (contoh)                          |
| ------ | ------------ | ---- | -------------------------------------------------------------------- | ------------------------------------------------ |
| POST   | `/register`  | ❌   | `name`, `email`, `password`, `password_confirmation`, `device_name`  | `{ "token": "...", "user": { ... } }`            |
| POST   | `/login`     | ❌   | `email`, `password`, `device_name`                                   | `{ "token": "...", "user": { ... } }`            |
| GET    | `/me`        | ✅   | –                                                                    | `{ "data": { "id", "name", "email", "role" } }`  |
| GET    | `/dashboard` | ✅   | –                                                                    | lihat contoh di bawah                            |
| POST   | `/logout`    | ✅   | –                                                                    | `{ "message": "..." }`                           |

Objek `user`:

```json
{ "id": 1, "name": "Budi", "email": "budi@mail.com", "role": "user" }
```

Respons `/dashboard`:

```json
{
  "data": {
    "totalUser": 10,
    "totalRuangan": 5,
    "totalBooking": 20,
    "ruanganTersedia": 3
  }
}
```

Error validasi mengikuti format Laravel:

```json
{ "message": "...", "errors": { "email": ["Email sudah digunakan."] } }
```

## Troubleshooting

**"Tidak dapat terhubung ke server."**
- Pastikan backend berjalan di port `8000`.
- Emulator Android harus memakai `10.0.2.2`, bukan `localhost`.
- HP fisik: isi `_lanHost` dengan IP komputer, jalankan backend dengan `--host=0.0.0.0`, dan pastikan HP dan komputer berada di Wi-Fi yang sama.
- Cek firewall Windows tidak memblokir port `8000`.

**Request HTTP diblokir di Android**
Project ini sudah mengaktifkan `android:usesCleartextTraffic="true"` di `AndroidManifest.xml`, jadi HTTP (non-HTTPS) diizinkan untuk development.

**Request diblokir di iOS**
iOS memblokir HTTP secara default. Tambahkan pengecualian `NSAppTransportSecurity` → `NSAllowsArbitraryLoads` di `ios/Runner/Info.plist` (hanya untuk development).

**Error CORS saat dijalankan di Web**
Izinkan origin Flutter web di konfigurasi CORS backend (misalnya `config/cors.php` di Laravel).

**Dependency error / build aneh**
```bash
flutter clean
flutter pub get
```

---

Dibuat dengan Flutter 💙
#   M o b i l e - L a n j u t a n - p u r w a  
 