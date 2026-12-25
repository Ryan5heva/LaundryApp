# LaundryApp

## Identitas Mahasiswa

- Nama: Ryan Sheva Danarindra
- NIM: 2305101016
- Kelas: 7B
- Program Studi: Teknik Informatika
- Mata Kuliah: Pemrograman Mobile
- Tahun Akademik: 2026-2027

## Deskripsi Proyek

LaundryApp adalah aplikasi Android untuk manajemen usaha laundry sederhana.
Aplikasi memungkinkan admin mencatat pesanan pelanggan, menghitung biaya
secara otomatis, memantau status pengerjaan, serta mencari dan memfilter
data pesanan. Seluruh data disimpan di perangkat menggunakan SQLite.

## Latar Belakang dan Permasalahan

Pencatatan pesanan laundry sering dilakukan secara manual di buku atau kertas.
Cara ini menyulitkan pencarian data pelanggan, perhitungan total biaya memakan
waktu, dan status pesanan mudah terlewat. Dibutuhkan aplikasi yang membantu
pencatatan pesanan secara cepat, akurat, dan mudah dipantau.

## Tujuan Pengembangan

1. Mencatat pesanan laundry secara digital dengan data yang tersimpan permanen.
2. Menghitung total harga dan estimasi selesai secara otomatis.
3. Memudahkan pencarian dan pemantauan status pesanan.
4. Menerapkan konsep pemrograman mobile: Activity, RecyclerView, ViewBinding,
   dan penyimpanan data lokal dengan SQLite.

## Teknologi dan Framework yang Digunakan

### Mobile
- Bahasa Pemrograman: Kotlin
- Framework: Android SDK (Empty Views Activity, tanpa Jetpack Compose)
- Tools: Android Studio, Gradle Kotlin DSL
- Komponen UI: XML Layout, RecyclerView, ViewBinding, Material Design 3
- Minimum SDK: API 24 (Android 7.0)

### Backend
Tidak menggunakan backend. Aplikasi bekerja sepenuhnya di perangkat (offline).

### Database
- DBMS: SQLite (melalui SQLiteOpenHelper)
- Nama Database: LaundryDB
- Nama Tabel: laundry

## Arsitektur Aplikasi

Aplikasi terdiri dari satu modul mobile yang berjalan langsung di perangkat.
Activity menampilkan antarmuka pengguna, sedangkan `DatabaseHelper` menjadi
satu-satunya penghubung ke database SQLite.

```
Activity (Login, Dashboard, Daftar, Tambah/Edit, Detail)
        │
        ▼
LaundryAdapter (RecyclerView)  ◄──►  Laundry.kt (model & konstanta)
        │
        ▼
DatabaseHelper (SQLiteOpenHelper)
        │
        ▼
SQLite: LaundryDB → tabel laundry
```

Alur data:
1. Pengguna mengisi form, lalu Activity memanggil fungsi di `DatabaseHelper`.
2. `DatabaseHelper` menjalankan query SQL dengan parameter (`?`) untuk keamanan.
3. Hasil query diubah menjadi objek `Laundry` dan ditampilkan kembali di layar.

## Fitur Aplikasi

1. Login lokal dengan validasi input (akun demo: admin / admin123).
2. Dashboard dengan statistik real dari database: total pesanan dan jumlah per status.
3. CRUD pesanan: tambah, lihat daftar, lihat detail, edit, dan hapus dengan konfirmasi.
4. Perhitungan total harga otomatis: berat × harga per kg sesuai jenis laundry.
5. Estimasi tanggal selesai otomatis berdasarkan jenis laundry.
6. Pencarian berdasarkan nama pelanggan atau ID pesanan.
7. Filter berdasarkan status dan jenis laundry.
8. Ubah status pesanan melalui dialog pilihan.
9. Data tetap tersimpan setelah aplikasi ditutup.

## Struktur Repository

```
LaundryApp/
├── mobile/          Source code project Android (Android Studio)
├── database/
│   └── database.sql Struktur tabel dan contoh data SQLite
├── screenshots/     Bukti visual hasil implementasi aplikasi
├── README.md        Dokumentasi proyek
└── .gitignore       Daftar file yang tidak diunggah
```

Isi penting di dalam `mobile/app/src/main/java/com/example/laundryapp/`:
- `MainActivity.kt`: layar pembuka, mengarahkan ke Login atau Dashboard.
- `LoginActivity.kt`: halaman login.
- `DashboardActivity.kt`: statistik dan pesanan terbaru.
- `LaundryListActivity.kt`: daftar pesanan dengan pencarian dan filter.
- `AddLaundryActivity.kt`: form tambah dan edit pesanan.
- `DetailLaundryActivity.kt`: detail, ubah status, dan hapus pesanan.
- `DatabaseHelper.kt`: pembuatan database dan seluruh operasi CRUD.
- `LaundryAdapter.kt`: adapter RecyclerView.
- `Laundry.kt`: model data dan konstanta aplikasi.

## Persyaratan Menjalankan Aplikasi

- Android Studio (disarankan versi terbaru)
- JDK 17 atau yang disediakan Android Studio
- Android SDK dengan API 24 atau lebih tinggi
- Emulator Android atau perangkat Android fisik dengan USB Debugging aktif

## Cara Menjalankan Aplikasi

1. Clone repository ini atau unduh sebagai ZIP.
2. Buka Android Studio, pilih **File → Open**, lalu pilih folder `mobile/`.
3. Tunggu proses Gradle Sync selesai.
4. Pilih emulator atau perangkat fisik pada daftar perangkat.
5. Tekan tombol **Run** (Shift+F10).
6. Login dengan username `admin` dan password `admin123`.
7. Tambahkan pesanan dari tombol **+** untuk menguji fitur.

## Petunjuk Konfigurasi Koneksi Database

Aplikasi terhubung ke SQLite yang berjalan di dalam perangkat, sehingga
tidak memerlukan server atau konfigurasi koneksi tambahan. Konfigurasinya
berada di `DatabaseHelper.kt`:

- `DATABASE_NAME = "LaundryDB"`
- `DATABASE_VERSION = 1`

Database dibuat otomatis saat aplikasi pertama kali mengakses data.

## Petunjuk Import Database

Tidak perlu import manual untuk menjalankan aplikasi. File `database/database.sql`
disediakan sebagai dokumentasi struktur tabel dan contoh data. Untuk melihat
atau mengimpor file tersebut:

1. Buka aplikasi **DB Browser for SQLite** (sqlitebrowser.org).
2. Pilih **File → New Database**, lalu simpan sebagai `LaundryDB.db`.
3. Pilih **File → Import → Database from SQL file**, lalu pilih `database/database.sql`.
4. Klik **Write Changes**.

Di Android Studio, data juga dapat dilihat langsung melalui **View → Tool Windows →
App Inspection → Database Inspector** saat aplikasi berjalan.

## Screenshot Hasil Implementasi

Screenshot tersedia pada folder `screenshots/`:

- `halaman-utama.png`: Dashboard dengan statistik pesanan.
- `halaman-kedua.png`: Daftar pesanan dengan pencarian dan filter.
- `hasil-implementasi.png`: Detail pesanan dan hasil implementasi fitur.

Screenshot struktur dan isi tabel database tersedia pada folder `database/`:

- `struktur-tabel.png`: Struktur tabel `laundry` di Database Inspector.
- `isi-tabel.png`: Isi tabel `laundry` setelah data ditambahkan.

## File APK

Tidak disertakan. File APK dapat dibuat melalui **Build → Build App Bundle(s) / APK(s) →
Build APK(s)** di Android Studio. File hasil build berada di
`mobile/app/build/outputs/apk/debug/app-debug.apk`.

## Referensi

- Dokumentasi Android Developers: https://developer.android.com
- Dokumentasi SQLiteOpenHelper: https://developer.android.com/reference/android/database/sqlite/SQLiteOpenHelper
- Material Design 3: https://m3.material.io
- DB Browser for SQLite: https://sqlitebrowser.org
