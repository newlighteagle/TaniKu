# TaniKu

**Teman bertani Anda.** TaniKu adalah aplikasi Flutter untuk petani: prakiraan cuaca 7 hari per kabupaten lengkap dengan saran kegiatan tani, forum Tanya Agronomis yang realtime, dan tips budidaya.

Final Project Bootcamp Flutter Mobile Apps Development – SanberCode.

| | |
|---|---|
| **Unduh APK** | [TaniKu-v1.0.0.apk (Google Drive)](https://drive.google.com/drive/folders/1d6XYYw4AUhFg4DrUPiJuB-Z6R6RlI6MP) |
| **Video demo** | [LINK_YOUTUBE](https://youtu.be/PbbVOjgCm7k) |
| **Versi** | 1.0.0 (Android) |

## Deskripsi

TaniKu dibuat untuk membantu petani di Indonesia merencanakan kegiatan bertani dan mendapatkan informasi budidaya dengan mudah. Ada dua masalah yang ingin dijawab. Pertama, petani butuh informasi cuaca yang langsung bisa dipakai, misalnya "kapan sebaiknya memupuk", bukan sekadar angka suhu. Kedua, petani butuh tempat bertanya kepada ahli pertanian (agronomis).

Pengguna mendaftar dan masuk dengan Firebase Authentication. Setiap akun memiliki peran **petani** atau **agronomis** yang disimpan di Cloud Firestore. Data cuaca diambil dari REST API publik **Open-Meteo**. Forum dan tips memakai **Cloud Firestore**.

## Fitur & halaman

| Halaman | Isi |
|---|---|
| Splash & Onboarding | Logo dan 3 slide pengenalan (cek cuaca kebun, tanya agronomis, bertani lebih tenang), dengan tombol Masuk/Daftar. Pengguna yang sudah login langsung diarahkan ke Beranda |
| Daftar / Masuk | Firebase Authentication (email & password) dengan validasi form dan pesan error berbahasa Indonesia. Akun baru otomatis berperan *petani* |
| Beranda | Sapaan nama pengguna dan menu kategori: Cuaca, Tanya Agronomis, Tips Budidaya, Profil |
| Prakiraan Cuaca (Data API) | Prakiraan 7 hari dari Open-Meteo: kondisi cuaca, suhu min–maks, peluang hujan, dan **saran kegiatan tani**. Ada 6 pilihan kabupaten: Bogor, Garut, Brebes, Malang, Karo, Gowa |
| Tanya Agronomis | Forum tanya jawab **realtime**: pertanyaan dan jawaban baru langsung muncul tanpa refresh. Penulis bisa **mengedit** dan **menghapus** tulisannya sendiri. Hapus bersifat *soft delete* (teks tetap terlihat dicoret) dan bisa dibatalkan lewat **BATALKAN** atau **Pulihkan**. Jawaban dari akun agronomis diberi label **✔ Agronomis** |
| Tips Budidaya | Daftar dan detail artikel tips bertani (persiapan lahan, penyiraman, hama, pemupukan) |
| Profil | Data akun, badge peran, tentang aplikasi, identitas pembuat, dan tombol Keluar |

**Saran kegiatan tani** ditentukan dari peluang hujan harian:

| Peluang hujan | Saran |
|---|---|
| ≥ 70% | Peluang hujan tinggi. Tunda pemupukan dan penyemprotan. |
| 40–69% | Cuaca tidak menentu. Pantau langit sebelum ke ladang. |
| < 40% | Cuaca mendukung untuk menyemprot, memupuk, atau panen. |

## Desain aplikasi

Tampilan final aplikasi (APK release di Android):

<table>
  <tr>
    <td align="center"><img src="docs/screenshots/01-splash.png" width="200"><br>Splash</td>
    <td align="center"><img src="docs/screenshots/02-onboarding.png" width="200"><br>Onboarding</td>
    <td align="center"><img src="docs/screenshots/03-register.png" width="200"><br>Daftar</td>
    <td align="center"><img src="docs/screenshots/04-login.png" width="200"><br>Masuk</td>
  </tr>
  <tr>
    <td align="center"><img src="docs/screenshots/05-beranda.png" width="200"><br>Beranda</td>
    <td align="center"><img src="docs/screenshots/06-cuaca.png" width="200"><br>Prakiraan Cuaca</td>
    <td align="center"><img src="docs/screenshots/07-tips.png" width="200"><br>Tips Budidaya</td>
    <td align="center"><img src="docs/screenshots/08-tips-detail.png" width="200"><br>Detail Tips</td>
  </tr>
  <tr>
    <td align="center"><img src="docs/screenshots/09-forum.png" width="200"><br>Tanya Agronomis</td>
    <td align="center"><img src="docs/screenshots/10-forum-detail.png" width="200"><br>Detail & Jawaban Agronomis</td>
    <td align="center"><img src="docs/screenshots/11-profil.png" width="200"><br>Profil</td>
    <td></td>
  </tr>
</table>

## API & layanan

### Open-Meteo Forecast API (REST)
- Endpoint: `GET https://api.open-meteo.com/v1/forecast`. Gratis dan tanpa API key.
- Parameter: `latitude`, `longitude`, `daily=weather_code,temperature_2m_max,temperature_2m_min,precipitation_probability_max`, `timezone=Asia/Jakarta`.
- Diakses dengan **Dio**. Kode cuaca WMO (`weather_code`) diterjemahkan menjadi kondisi berbahasa Indonesia (cerah, berawan, hujan lokal, badai petir, dll).

### Firebase
- **Firebase Authentication**: daftar, masuk, keluar (email & password).
- **Cloud Firestore**:

| Koleksi | Isi |
|---|---|
| `users/{uid}` | `name`, `email`, `role` (`petani` / `agronomis`) |
| `tips/{id}` | `title`, `category`, `content`, `order` (dikelola lewat Firebase Console) |
| `questions/{id}` | `text`, `authorId`, `authorName`, `authorRole`, `createdAt`, `editedAt`, `deleted` |
| `questions/{id}/answers/{id}` | field yang sama dengan pertanyaan |

- **Security Rules**:
  - hanya pengguna login yang bisa membaca;
  - peran tidak bisa diubah dari aplikasi (agronomis ditetapkan lewat Console);
  - `authorRole` pada pos dicocokkan dengan `users/{uid}.role`, sehingga label Agronomis tidak bisa dipalsukan;
  - hanya penulis yang bisa mengedit, menghapus (soft delete), atau memulihkan posnya;
  - hapus permanen ditolak.

## Teknologi

| | |
|---|---|
| Framework | Flutter 3.47 · Dart 3 |
| State management | **BLoC** (`flutter_bloc`): `AuthBloc`, `WeatherBloc`, `TipsBloc`, `QuestionsBloc`, `AnswersBloc` (stream Firestore lewat `emit.forEach`) |
| Navigasi | `go_router`, dengan `StatefulShellRoute` untuk bottom navigation (Beranda · Diskusi · Profil) |
| HTTP client | `dio` |
| Dependency injection | `get_it` |
| Backend | `firebase_core`, `firebase_auth`, `cloud_firestore` |
| Arsitektur | Clean Architecture per fitur: **domain** (entity, kontrak repository, use case) · **data** (model, data source, implementasi repository) · **presentation** (bloc, pages, widgets) |

## Struktur proyek

```
lib/
├── core/               routes (go_router), theme, utils, widgets bersama (shell bottom nav)
├── features/
│   ├── auth/           domain · data (Firebase Auth + Firestore users) · presentation
│   ├── weather/        domain · data (Dio + Open-Meteo) · presentation
│   ├── tips/           domain · data (Firestore) · presentation
│   ├── discussion/     domain · data (Firestore realtime) · presentation
│   ├── splash/  onboarding/  home/  profile/
├── injection.dart      registrasi dependency (GetIt)
├── firebase_options.dart
└── main.dart
```

## Menjalankan

```bash
git clone https://github.com/newlighteagle/TaniKu.git
cd TaniKu
flutter pub get
flutter run
```

Build APK:

```bash
flutter build apk --release
```

## Pembuat

**Sofyan Agus Salim**, peserta Bootcamp Flutter SanberCode
sofyan.agus18@gmail.com · [github.com/newlighteagle](https://github.com/newlighteagle)
