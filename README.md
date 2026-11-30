# MyPortfolio Mobile

**Nama:** Aisyah Zayyana Hanifah

**NPM:** 2506609132

**Kelas:** PBP F

## Deskripsi

MyPortfolio Mobile merupakan aplikasi portofolio pribadi berbasis mobile yang dikembangkan menggunakan Flutter dan Dart sebagai pengembangan dari website portofolio yang telah dibuat pada proyek PBP sebelumnya. Aplikasi ini terintegrasi dengan backend Django REST Framework untuk mengambil dan mengelola data portofolio pengguna.

## Features

- Personal information yang menampilkan NPM, nama lengkap, dan kelas.
- Daftar dan detail Education serta Experience dari backend Django yang dapat diakses tanpa login.
- Add Education dan Add Experience dengan autentikasi token.
- Login dan logout, termasuk penanganan sesi kedaluwarsa (401).
- Unit test `ApiClient` menggunakan `MockClient`.
- Interactive menu menggunakan ItemCard.
- SnackBar notification ketika tombol ditekan.
- Custom background color untuk setiap tombol menu.
- Responsive scrolling layout.

## Tech Stack

- Flutter
- Dart
- Material Design
- Django REST Framework
- Provider
- JSON Serializable
- HTTP
- Git & GitHub

## Project Structure

```text
myportofolio_mobile/
├── .github/
│   └── workflows/
│       └── main.yaml                 # GitHub Actions CI/CD
├── android/                          # Konfigurasi aplikasi Android
├── ios/                              # Konfigurasi aplikasi iOS
├── web/                              # Konfigurasi Flutter Web
├── linux/                            # Konfigurasi Linux
├── macos/                            # Konfigurasi macOS
├── windows/                          # Konfigurasi Windows
├── lib/
│   ├── main.dart                     # Entry point dan konfigurasi Provider
│   ├── config.dart                   # Konfigurasi API_BASE_URL
│   ├── models/
│   │   ├── education.dart            # Model Education
│   │   ├── education.g.dart          # Hasil code generation
│   │   ├── experience.dart           # Model Experience
│   │   └── experience.g.dart         # Hasil code generation
│   ├── screens/
│   │   ├── menu.dart                 # Halaman utama
│   │   ├── login_screen.dart         # Halaman login
│   │   ├── education_form.dart       # Form tambah Education
│   │   ├── education_list_screen.dart
│   │   ├── education_detail_screen.dart
│   │   ├── experience_form.dart      # Form tambah Experience
│   │   ├── experience_list_screen.dart
│   │   └── experience_detail_screen.dart
│   ├── services/
│   │   ├── api_client.dart           # Komunikasi dengan backend API
│   │   └── auth_state.dart           # State autentikasi pengguna
│   ├── utils/
│   │   └── date_format.dart          # Helper format tanggal
│   └── widgets/
│       ├── auth_guard.dart           # Helper ensureLoggedIn
│       ├── item_card.dart            # Widget kartu menu
│       ├── left_drawer.dart          # Drawer navigasi
│       ├── education_navigation.dart # Navigasi Education
│       └── experience_navigation.dart # Navigasi Experience
├── test/
│   └── api_client_test.dart          # Unit test ApiClient
├── analysis_options.yaml             # Konfigurasi Dart analyzer
├── pubspec.yaml                      # Dependensi proyek
├── pubspec.lock                      # Versi dependensi
├── .gitignore
└── README.md
```

## Local Setup

Backend Django: [github.com/aisyahzh/myportofolio](https://github.com/aisyahzh/myportofolio)

API yang di-deploy: [MyPortfolio API](https://aisyah-zayyana-myportofolio.pws.cs.ui.ac.id/api/v1/)

### 1. Clone Repository

```bash
git clone https://github.com/aisyahzh/myportofolio_mobile.git
cd myportofolio_mobile
```

### 2. Install Dependencies dan Generate Kode

Membutuhkan Flutter SDK stable dan Dart SDK yang sesuai dengan versi pada `pubspec.yaml`.

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
```

Berkas `*.g.dart` merupakan hasil code generation sehingga tidak disimpan di Git. Oleh karena itu, perintah `build_runner` perlu dijalankan setelah melakukan clone repository dan setiap kali model mengalami perubahan.

### 3. Jalankan Backend Lokal (Opsional)

```bash
git clone https://github.com/aisyahzh/myportofolio.git
cd myportofolio
python -m venv env
env\Scripts\activate
pip install -r requirements.txt
python manage.py migrate
python manage.py createsuperuser
python manage.py runserver
```

Untuk macOS/Linux, aktivasi virtual environment menggunakan:

```bash
source env/bin/activate
```

### 4. Jalankan Aplikasi

Untuk Android Emulator dengan backend lokal:

```bash
flutter run
```

Untuk Chrome dengan backend lokal:

```bash
flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:8000
```

Untuk menggunakan API yang sudah di-deploy:

```bash
flutter run --dart-define=API_BASE_URL=https://aisyah-zayyana-myportofolio.pws.cs.ui.ac.id
```

### 5. Pemeriksaan Kode

Jalankan perintah berikut untuk memeriksa format, static analysis, dan test:

```bash
dart format --output=none --set-exit-if-changed lib test
flutter analyze
flutter test
```

### CI/CD

GitHub Actions dijalankan melalui workflow `.github/workflows/main.yaml` setiap kali terdapat push ke branch `main` atau pull request.

Workflow terdiri dari dua job utama, yaitu `build` dan `build_apk`.

Job `build` menggunakan reusable workflow dari `VeryGoodOpenSource/very_good_workflows` untuk menjalankan pemeriksaan kualitas kode, termasuk pemasangan dependencies, code generation, formatting, static analysis, dan automated testing.

Setelah job `build` berhasil, job `build_apk` akan menjalankan proses build aplikasi Android dalam mode release. Hasil build kemudian diunggah sebagai artifact dengan nama `app-release-apk`, sehingga dapat diunduh melalui halaman GitHub Actions.

URL backend yang digunakan pada proses build APK diatur melalui repository variable GitHub Actions bernama `API_BASE_URL`.

## Development Progress

### Tutorial 08

- Melakukan setup Flutter SDK dan IDE.
- Membuat proyek Flutter bernama `myportofolio_mobile`.
- Memahami struktur dasar proyek Flutter.
- Memisahkan kode halaman utama ke dalam file `menu.dart`.
- Mengubah `MyHomePage` menjadi `StatelessWidget`.
- Membuat widget `InfoCard` untuk menampilkan informasi pemilik portofolio.
- Membuat widget `ItemCard` untuk menampilkan menu aksi portofolio.

### Tugas 7

- Melanjutkan pengembangan proyek Flutter dari Tutorial 08.
- Mengganti informasi contoh dengan identitas pribadi.
- Menambahkan informasi NPM, Name, dan Class menggunakan `InfoCard`.
- Menambahkan lima menu aksi, yaitu Education, Experience, Add Education, Add Experience, dan Logout.
- Menambahkan ikon yang sesuai dengan setiap menu.
- Mengimplementasikan atribut `Color` pada model `ItemHomepage` agar setiap kartu memiliki warna latar yang berbeda.
- Menyesuaikan kombinasi warna menggunakan burgundy, cherry blossom, moss, sky blue, dan sand.
- Mengatur tata letak menu menggunakan `GridView.count` dengan dua kolom.
- Menempatkan tombol Logout secara terpisah di bagian bawah halaman.
- Menambahkan `SnackBar` untuk memberikan notifikasi ketika tombol ditekan.
- Menambahkan scrolling agar seluruh konten dapat diakses pada layar dengan ukuran berbeda.
- Melakukan pengujian tampilan dan interaksi aplikasi.

### Tutorial 9 & Tugas 8

- Melanjutkan pengembangan MyPortfolio Mobile dari Tugas 7.
- Membuat formulir Add Experience dan Add Education untuk menambahkan informasi portofolio.
- Menggunakan `StatefulWidget`, `Form`, dan `GlobalKey<FormState>` untuk mengelola input serta validasi formulir.
- Menambahkan validasi pada input, termasuk pemeriksaan data kosong, URL thumbnail, dan urutan tanggal.
- Mengimplementasikan tombol Simpan yang menampilkan dialog konfirmasi apabila data sudah valid.
- Menghubungkan menu Add Experience dan Add Education pada halaman utama serta drawer menggunakan navigasi Flutter.
- Menambahkan opsi Home pada drawer agar pengguna dapat kembali ke halaman utama.

### Tutorial 10 & Tugas 9

- Mengintegrasikan aplikasi Flutter dengan backend Django REST Framework melalui model `Experience` dan `Education` serta `ApiClient`.
- Mengimplementasikan autentikasi berbasis token, termasuk Login, Logout, pengelolaan sesi, dan pembatasan akses formulir.
- Membuat fitur Experience dan Education yang mencakup List Screen, Detail Screen, serta formulir untuk mengambil dan mengirim data ke backend.
- Menambahkan loading, error, empty state, refresh, serta penanganan `ApiException` dan sesi kedaluwarsa.
- Menambahkan unit test untuk `ApiClient` menggunakan `MockClient`.
- Mengonfigurasi GitHub Actions dengan `very_good_workflows` untuk pemeriksaan kode dan build APK release.


## Refleksi

### Tugas 7

**1. Jelaskan apa yang dimaksud dengan widget tree pada Flutter dan bagaimana hubungan induk-anak (parent-child) bekerja antar-widget!**

Widget tree adalah struktur hierarki yang menggambarkan hubungan antar-widget dalam aplikasi Flutter. Setiap widget dapat memiliki widget lain sebagai anaknya sehingga membentuk sebuah struktur seperti pohon.

Widget yang berada di bagian atas disebut parent, sedangkan widget yang berada di dalamnya disebut child. Parent menentukan bagaimana child disusun atau ditampilkan.

Pada proyek MyPortfolio Mobile, contohnya adalah `MaterialApp` yang menjadi root widget dan memiliki `MyHomePage` sebagai halaman utama. Di dalam `MyHomePage`, terdapat `Scaffold` yang memiliki `AppBar` dan `body`. Selanjutnya, bagian body berisi widget seperti `Padding`, `Column`, `Row`, `InfoCard`, dan `GridView`.

Hubungan parent-child ini membuat tampilan aplikasi dapat disusun menjadi bagian-bagian kecil yang lebih terstruktur. Dengan menggunakan widget tree, saya juga bisa memisahkan komponen tertentu menjadi widget tersendiri agar lebih mudah digunakan kembali dan dikelola.

**2. Sebutkan semua widget yang kamu gunakan dalam proyek ini dan jelaskan fungsinya masing-masing!**

Pada proyek MyPortfolio Mobile, saya menggunakan beberapa widget Flutter untuk menyusun tampilan dan interaksi aplikasi, yaitu:

- `MaterialApp`: Menjadi pembungkus utama aplikasi dan menyediakan konfigurasi tema serta halaman awal.
- `Scaffold`: Menyediakan struktur dasar halaman aplikasi, seperti AppBar dan body.
- `AppBar`: Menampilkan bagian header aplikasi dengan judul MyPortfolio.
- `StatelessWidget`: Digunakan sebagai superclass untuk widget yang tidak membutuhkan perubahan state internal, seperti MyHomePage, InfoCard, dan ItemCard.
- `Padding`: Memberikan jarak antara konten dengan batas area di sekitarnya.
- `SingleChildScrollView`: Memungkinkan halaman digulir ketika kontennya melebihi ukuran layar.
- `Column`: Menyusun widget secara vertikal.
- `Row`: Menyusun widget secara horizontal.
- `Center`: Menempatkan child di bagian tengah area yang tersedia.
- `Card`: Menampilkan informasi profil dalam bentuk kartu.
- `Container`: Mengatur ukuran, padding, dan tata letak konten.
- `SizedBox`: Memberikan jarak atau menentukan ukuran widget.
- `Text`: Menampilkan teks seperti identitas pemilik dan nama menu.
- `Icon`: Menampilkan ikon yang mewakili setiap menu.
- `GridView.count`: Menampilkan kumpulan menu dalam bentuk grid dengan jumlah kolom yang ditentukan.
- `Material`: Menjadi dasar tampilan kartu menu dan mengatur warna latar serta bentuk sudutnya.
- `InkWell`: Memberikan respons interaksi ketika kartu ditekan.
- `SnackBar`: Menampilkan pesan singkat sebagai feedback kepada pengguna.
- `ScaffoldMessenger`: Mengelola dan menampilkan SnackBar pada halaman.
- `MediaQuery`: Mengakses informasi ukuran layar untuk menyesuaikan ukuran komponen.
- `ThemeData`: Mengatur tema visual aplikasi.
- `ColorScheme`: Menyediakan skema warna yang digunakan dalam tema aplikasi.

Selain widget bawaan Flutter tersebut, saya juga membuat beberapa komponen sendiri, yaitu:

- `MyHomePage`: Widget halaman utama yang menampilkan informasi profil dan menu portofolio.
- `InfoCard`: Widget untuk menampilkan informasi NPM, nama, dan kelas dalam bentuk kartu.
- `ItemCard`: Widget untuk menampilkan tombol menu beserta ikon, warna, dan interaksi SnackBar.

Saya juga membuat class `ItemHomepage` sebagai model untuk menyimpan informasi setiap menu, seperti nama, ikon, dan warna kartu. Class ini bukan widget, tetapi membantu mengatur data menu agar lebih terstruktur.

**3. Apa fungsi dari widget MaterialApp? Jelaskan mengapa widget ini umumnya digunakan sebagai root widget pada aplikasi Flutter!**

`MaterialApp` merupakan widget yang menyediakan konfigurasi dasar untuk aplikasi Flutter yang menggunakan Material Design. Widget ini mengatur beberapa hal seperti tema aplikasi, navigasi, dan halaman awal yang akan ditampilkan.

Pada proyek saya, `MaterialApp` digunakan sebagai root widget di dalam fungsi `main()` melalui pemanggilan `runApp(const MyApp())`. Di dalam `MaterialApp`, saya mengatur judul aplikasi, tema menggunakan `ThemeData`, serta halaman awal menggunakan `MyHomePage`.

`MaterialApp` umumnya digunakan sebagai root widget karena menyediakan berbagai fitur dasar yang dibutuhkan aplikasi sehingga widget-widget di bawahnya dapat menggunakan konfigurasi tersebut secara konsisten. Dengan begitu, pengaturan tema dan navigasi aplikasi menjadi lebih mudah dikelola.

**4. Jelaskan perbedaan antara StatelessWidget dan StatefulWidget! Kapan kita sebaiknya memilih StatelessWidget dan kapan harus menggunakan StatefulWidget?**

`StatelessWidget` adalah widget yang tidak memiliki state internal yang dapat berubah selama widget tersebut digunakan. Tampilan yang dihasilkan bergantung pada nilai atau data yang diberikan ketika widget dibuat. Sementara itu, `StatefulWidget` adalah widget yang memiliki state yang dapat berubah selama aplikasi berjalan. Perubahan state tersebut dapat menyebabkan widget dibangun ulang menggunakan `setState()`.

Pada proyek MyPortfolio Mobile, saya menggunakan `StatelessWidget` pada `MyHomePage`, `InfoCard`, dan `ItemCard`. Hal ini karena ketiga widget tersebut hanya menampilkan informasi dan komponen menu berdasarkan data yang sudah diberikan. Menurut saya, `StatelessWidget` lebih cocok digunakan ketika tampilan tidak perlu mengelola perubahan data secara internal. Sebaliknya, `StatefulWidget` lebih tepat digunakan ketika terdapat interaksi yang menyebabkan perubahan tampilan, misalnya form dengan input pengguna, tombol untuk mengubah status, atau fitur yang memerlukan pembaruan data secara langsung.

Dengan memilih jenis widget yang sesuai, kode aplikasi dapat menjadi lebih sederhana dan mudah dipahami.

**5. Apa itu BuildContext dan mengapa penting di Flutter? Bagaimana penggunaannya di dalam metode build?**

`BuildContext` adalah objek yang merepresentasikan posisi sebuah widget di dalam widget tree. Melalui `BuildContext`, sebuah widget dapat mengakses informasi dan fitur yang disediakan oleh widget-widget di atasnya. `BuildContext` penting karena Flutter menggunakannya untuk mengetahui posisi widget sehingga widget tersebut dapat mengakses konfigurasi seperti tema, ukuran layar, dan layanan lain yang tersedia pada widget tree.

Pada proyek saya, `BuildContext` digunakan di dalam metode `build()` pada beberapa widget. Contohnya, saya menggunakan `Theme.of(context).colorScheme.primary` untuk mengambil warna utama dari tema aplikasi. Selain itu, saya juga menggunakan `MediaQuery.of(context).size.width` untuk mendapatkan lebar layar sehingga ukuran kartu informasi dapat disesuaikan dengan ukuran perangkat. Saya juga menggunakan `ScaffoldMessenger.of(context)` di dalam fungsi `onTap` pada `ItemCard` untuk menampilkan SnackBar ketika pengguna menekan tombol menu.

Jadi, `BuildContext` membantu widget berinteraksi dengan lingkungan tempat widget tersebut berada di dalam widget tree.

**6. Jelaskan konsep hot reload di Flutter dan apa perbedaannya dengan hot restart! Kapan kita tidak bisa hanya mengandalkan hot reload dan harus melakukan hot restart atau full restart?**

Hot reload merupakan fitur Flutter yang memungkinkan developer melihat perubahan kode secara langsung tanpa harus menjalankan ulang seluruh aplikasi. Fitur ini mempertahankan state aplikasi yang sedang berjalan sehingga proses pengembangan menjadi lebih cepat.

Hot restart berbeda dengan hot reload karena hot restart akan memulai ulang aplikasi dari awal. Akibatnya, state aplikasi yang sedang berjalan akan di-reset, tetapi developer tidak perlu membangun ulang aplikasi sepenuhnya seperti pada full restart.

Pada saat mengembangkan MyPortfolio Mobile, saya menggunakan hot reload untuk melihat perubahan tampilan setelah mengatur warna kartu, ukuran tombol, dan tata letak menu. Dengan begitu, saya dapat langsung melihat hasil perubahan tanpa harus menjalankan ulang aplikasi dari awal.

Hot reload biasanya cukup digunakan ketika melakukan perubahan pada tampilan atau isi widget. Namun, hot restart diperlukan ketika perubahan berkaitan dengan inisialisasi aplikasi atau state awal yang tidak diperbarui melalui hot reload.

Sementara itu, full restart diperlukan ketika perubahan melibatkan konfigurasi native atau perubahan lain yang membutuhkan proses build ulang aplikasi, misalnya perubahan konfigurasi Android atau iOS dan penambahan plugin native tertentu.

Dengan adanya fitur hot reload dan hot restart, proses pengembangan aplikasi Flutter menjadi lebih efisien karena saya tidak perlu selalu menjalankan ulang aplikasi secara keseluruhan setiap kali melakukan perubahan.

### Tugas 8

**1. Jelaskan perbedaan antara `Navigator.push()`, `Navigator.pushReplacement()`, dan `Navigator.pop()`. Metode apa yang digunakan untuk membuka formulir dari kartu aksi? Jelaskan juga bagaimana opsi Home di drawer membawa pengguna kembali ke halaman utama.**

`Navigator.push()` digunakan untuk membuka halaman baru tanpa menghapus halaman sebelumnya dari navigation stack. Dengan begitu, pengguna masih bisa kembali ke halaman sebelumnya. Sementara itu, `Navigator.pushReplacement()` digunakan untuk membuka halaman baru sekaligus menggantikan halaman yang sedang dibuka. Berbeda dengan keduanya, `Navigator.pop()` digunakan untuk menutup halaman yang sedang aktif dan kembali ke halaman sebelumnya.

Pada proyek MyPortfolio Mobile, saya menggunakan `Navigator.push()` pada kartu Add Experience dan Add Education untuk membuka formulir masing-masing. Saya memilih metode ini karena pengguna masih perlu bisa kembali ke halaman sebelumnya setelah selesai mengisi formulir.

Untuk opsi Home pada drawer, saya menggunakan `Navigator.pushReplacement()` agar pengguna dapat kembali ke halaman utama tanpa harus melewati halaman-halaman yang sebelumnya dibuka ketika menekan tombol Back.

**2. Bagaimana susunan `Scaffold`, `AppBar`, dan `Drawer` membantu menjaga struktur halaman tetap konsisten? Berikan satu contoh penggunaan warna tema portofolio di lebih dari satu halaman.**

`Scaffold` membantu menyediakan struktur dasar halaman, seperti `AppBar`, `body`, dan `Drawer`. `AppBar` digunakan sebagai bagian atas halaman, sedangkan `Drawer` memudahkan pengguna berpindah ke halaman lain. Dengan menggunakan struktur yang sama, halaman Home, Experience, dan Education memiliki tampilan serta navigasi yang lebih konsisten.

Salah satu contohnya adalah penggunaan warna utama dari tema aplikasi melalui `Theme.of(context).colorScheme.primary`. Warna ini dapat digunakan pada halaman utama maupun halaman formulir, sehingga tampilan aplikasi tetap memiliki keselarasan dengan tema portofolio yang sudah dibuat sebelumnya.

**3. Mengapa tata letak tersebut dipilih untuk formulir? Jelaskan peran widget pengatur jarak dan widget penggulir ketika ruang layar terbatas.**

Saya memilih tata letak vertikal untuk formulir karena menurut saya susunan ini lebih mudah diikuti ketika pengguna mengisi beberapa field secara berurutan. Widget seperti `Padding` digunakan untuk memberikan jarak dari tepi layar, sedangkan `SizedBox` membantu mengatur jarak antar-komponen agar formulir tidak terlihat terlalu rapat.

Selain itu, saya menggunakan `SingleChildScrollView` agar formulir tetap bisa digulir ketika seluruh input tidak muat di layar. Hal ini cukup penting, terutama ketika pengguna mengisi formulir pada layar yang kecil atau ketika keyboard sedang terbuka. Dengan begitu, semua field tetap bisa diakses dengan nyaman.

**4. Apa peran `GlobalKey<FormState>`, `validator`, dan `validate()` saat tombol Simpan ditekan? Berikan satu contoh nilai yang ditolak oleh validasi dan jelaskan mengapa memilih jenis input atau papan ketik saja belum cukup.**

`GlobalKey<FormState>` digunakan untuk mengakses state dari widget `Form`, sehingga saya bisa menjalankan validasi pada seluruh field formulir. Setiap field memiliki `validator` yang bertugas memeriksa apakah input sudah sesuai dengan ketentuan. Ketika tombol Simpan ditekan, `validate()` akan menjalankan validator tersebut.

Jika ada input yang tidak valid, `validate()` akan mengembalikan nilai `false` dan pesan kesalahan akan ditampilkan pada field terkait. Sebaliknya, jika semua input valid, formulir dapat dilanjutkan ke proses berikutnya, yaitu menampilkan dialog konfirmasi.

Contohnya, input judul yang hanya berisi spasi akan ditolak karena sebenarnya belum memiliki isi yang bermakna. Menentukan jenis input atau keyboard memang dapat membantu pengguna memasukkan data dengan format tertentu, tetapi hal tersebut belum menjamin bahwa data yang dimasukkan sudah benar. Karena itu, validasi tetap diperlukan untuk memastikan data sesuai dengan ketentuan sebelum diproses.

### Tugas 9

**1. Mengapa kita menggunakan `@JsonSerializable(fieldRename: FieldRename.snake)` dan `@JsonKey(includeToJson: false)` alih-alih mengirim objek `Map<String, dynamic>` mentah langsung dari widget? Jelaskan satu bug yang dicegah atau dapat dicegah oleh pendekatan ini pada model bagianmu.**

Saya menggunakan `@JsonSerializable(fieldRename: FieldRename.snake)` agar nama properti pada model Dart otomatis disesuaikan dengan format field JSON yang digunakan Django REST Framework. Misalnya, `startedAt` pada Dart akan dipetakan menjadi `started_at` pada JSON. Sementara itu, `@JsonKey(includeToJson: false)` digunakan pada field seperti `id` yang ditentukan oleh server agar nilainya tetap bisa dibaca dari respons API, tetapi tidak ikut dikirim ketika membuat data baru. Dengan pendekatan ini, proses konversi JSON menjadi lebih terstruktur dan tidak perlu dilakukan secara manual di dalam widget. Salah satu kesalahan yang dapat dicegah adalah pengiriman nama field yang tidak sesuai dengan serializer Django atau pengiriman `id` yang seharusnya dibuat oleh backend.

**2. Mengapa `Future` yang diteruskan ke `FutureBuilder` harus diinisialisasi di dalam `initState()` alih-alih langsung di dalam `build()`, dan mengapa `ApiClient` sebaiknya melempar `ApiException` daripada mengembalikan `null` pada respons HTTP non-2xx?**

Saya menginisialisasi `Future` di dalam `initState()` agar request GET tidak dijalankan berulang kali setiap kali widget mengalami rebuild. Jika `Future` dibuat langsung di dalam `build()`, perubahan state dapat menyebabkan request yang sama dipanggil kembali. Dengan menyimpan Future sebagai variabel state, data hanya dimuat ulang ketika diperlukan, misalnya saat pengguna melakukan refresh. Selain itu, `ApiClient` menggunakan `ApiException` agar kegagalan HTTP dapat ditangani berdasarkan status responsnya. Contohnya, ketika menerima status 401, aplikasi dapat menghapus sesi pengguna dan meminta pengguna untuk login kembali. Jika hanya mengembalikan `null`, penyebab kegagalan akan lebih sulit diketahui dan ditangani.

**3. Bandingkan `SessionAuthentication` milik Django (dari Tutorial 04/07) dengan `TokenAuthentication` milik DRF (dari Tutorial 10). Mengapa `myportfolio_mobile` menggunakan `TokenAuthentication` sementara `SessionAuthentication` tetap diaktifkan pada backend Django?**

`SessionAuthentication` mengenali pengguna lewat cookie session yang disimpan dan dikirim otomatis oleh browser, sehingga request yang mengubah data memerlukan token CSRF. Sementara itu, `TokenAuthentication` mengenali pengguna dari header `Authorization: Token <key>` yang ditambahkan secara eksplisit oleh klien. Karena tidak dikirim otomatis oleh browser, cara ini lebih mudah dipakai aplikasi mobile yang tidak mengelola cookie. `SessionAuthentication` tetap diaktifkan karena halaman web Django dan browsable API masih memakai login berbasis session. Dengan demikian, website tetap dapat menggunakan mekanisme autentikasi sebelumnya, sedangkan Flutter menggunakan token untuk mengakses endpoint yang memerlukan autentikasi.

**4. Jelaskan peran job `build` (`very_good_workflows`) dan `build_apk` dalam pipeline `.github/workflows/main.yaml` milikmu (termasuk pemeriksaan apa saja yang dijalankan `very_good_workflows` di balik layar). Mengapa berkas `*.g.dart` dimasukkan ke `.gitignore` meskipun CI membutuhkannya untuk menganalisis dan membangun aplikasi?**

Job `build` menggunakan reusable workflow `very_good_workflows` untuk menjalankan pemeriksaan kualitas kode, seperti pemasangan dependencies, code generation, pemeriksaan format dengan Dart formatter, static analysis menggunakan `flutter analyze`, serta automated testing. Pada workflow saya, job ini juga menjalankan proses build code generation menggunakan `build_runner`. Setelah job `build` berhasil, job `build_apk` akan membangun aplikasi Android dalam mode release menggunakan `API_BASE_URL`, kemudian mengunggah hasilnya sebagai artifact bernama `app-release-apk`. Berkas `*.g.dart` dimasukkan ke `.gitignore` karena merupakan hasil code generation yang dapat dibuat ulang dari model sumber. Dengan tidak menyimpan file hasil generate di repository, perubahan kode menjadi lebih terorganisasi dan mengurangi kemungkinan konflik. CI tetap dapat menggunakannya karena proses `build_runner` dijalankan sebelum analisis dan build aplikasi.

## AI Disclosure

Saya menggunakan ChatGPT (OpenAI) dan Claude (Anthropic) sebagai alat bantu selama proses pengerjaan Tutorial 8, Tutorial 9, Tutorial 10, Tugas 7, Tugas 8, dan Tugas 9. AI membantu saya memahami konsep Flutter, menyusun dan meninjau kode, serta mencari penyebab error.

Saya tidak langsung menerapkan seluruh saran AI. Saya memeriksa kembali kode yang diberikan, menyesuaikannya dengan struktur folder dan implementasi proyek, menjalankan aplikasi, serta memperbaiki bagian yang belum sesuai. Saya tetap melakukan pemeriksaan dan pengujian secara manual untuk memastikan implementasi berjalan sesuai kebutuhan tugas.