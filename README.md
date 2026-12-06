# Modul 14 - Firebase (Create & Read)

Aplikasi Flutter sederhana untuk **Tugas Pendahuluan Modul 14** yang mengintegrasikan **Firebase Cloud Firestore** dengan fitur **Create** (`createUsers()`) dan **Read Real-Time** (`StreamUsers()` + `StreamBuilder`).

## Fitur
- **Read Real-Time (`StreamUsers`)**: Mengambil daftar data dari koleksi `users` di Cloud Firestore secara real-time menggunakan `StreamBuilder`.
- **Create (`createUsers`)**: Menambahkan data user baru (`name`, `description`, `createdAt`) melalui modal bottom sheet dengan validasi input.

> Catatan: Aplikasi ini dibatasi hanya pada fitur **Create** dan **Read** sesuai ketentuan Tugas Pendahuluan Modul 14.

---

## Panduan Setup Firebase (Android Emulator / Real Device)

> **Wajib menggunakan Emulator Android atau Real Device (bukan Web).**

1. **Buat Project Firebase**
   - Buka [Firebase Console](https://console.firebase.google.com/) dan klik **Add project**.
   - Ikuti langkah pembuatan project hingga selesai.

2. **Tambahkan Aplikasi Android**
   - Di halaman overview project Firebase, klik ikon **Android**.
   - Masukkan **Android package name**:
     ```
     com.example.modul_14
     ```
   - Unduh file **`google-services.json`**.
   - Letakkan file tersebut ke dalam folder:
     ```
     android/app/google-services.json
     ```
   - *(Opsional)* Jika menggunakan FlutterFire CLI, Anda juga dapat menjalankan `flutterfire configure` untuk menghasilkan konfigurasi Firebase secara otomatis.

3. **Aktifkan Cloud Firestore**
   - Pada menu kiri Firebase Console, pilih **Build > Firestore Database**.
   - Klik **Create database**, pilih **Start in test mode**, lalu pilih lokasi server dan klik **Enable**.
   - Aplikasi akan menyimpan dan membaca dokumen pada koleksi **`users`** dengan field `name`, `description`, dan `createdAt`.

4. **Jalankan di Emulator atau Real Device Android**
   ```bash
   flutter pub get
   flutter run
   ```
   Pastikan perangkat target yang dipilih adalah **Android Emulator** atau **Real Device Android** (bukan Chrome/Web).

---

## Panduan Upload ke GitHub

Repository Git lokal sudah diinisialisasi di folder ini. Untuk mengunggah ke GitHub:

1. Buat repository baru di GitHub (kosong, tanpa README/gitignore tambahan).
2. Hubungkan remote dan push ke GitHub:
   ```bash
   git remote add origin <REPO_URL>
   git branch -M main
   git push -u origin main
   ```
