# 📦 Inventaris Komputer - Aplikasi Mobile

Aplikasi mobile untuk manajemen inventaris komputer menggunakan Flutter dan Laravel API dengan autentikasi Sanctum.

---

## 👤 Identitas

| Field | Value |
|-------|-------|
| **Nama** | Athallah Tsany Satriyaji |
| **NIM** | H1D023013 |
| **Shift Baru** | A |
| **Shift Asal** | A |

---

## 🎥 Demo Aplikasi

### Part 1: Authentication & Inventory List
<!-- Register, Login, dan Tampilan List Inventaris -->
![Demo Part 1](part1.gif)

### Part 2: CRUD Operations
<!-- Create, Read, Update, Delete Inventaris -->
![Demo Part 2](part2.gif)

---

## 📱 Deskripsi Aplikasi

Aplikasi **Inventaris Komputer** adalah sistem manajemen inventaris berbasis mobile yang memungkinkan pengguna untuk:
- ✅ Registrasi dan login dengan autentikasi token
- ✅ Melihat daftar inventaris komputer
- ✅ Menambah inventaris baru
- ✅ Mengubah data inventaris
- ✅ Menghapus inventaris
- ✅ Melihat detail inventaris lengkap

Aplikasi ini menggunakan **Flutter** untuk frontend mobile dan **Laravel API** dengan **Laravel Sanctum** untuk autentikasi backend.

---

## 🔧 Teknologi yang Digunakan

### Frontend
- **Flutter** - Framework UI cross-platform
- **Dart** - Bahasa pemrograman
- **HTTP Package** - API communication
- **Shared Preferences** - Local storage untuk token

### Backend
- **Laravel 11** - PHP Framework
- **Laravel Sanctum** - API Authentication
- **MySQL** - Database
- **RESTful API** - Architecture

---

## 🌐 Spesifikasi API

**Base URL:** `http://127.0.0.1:8000/api`

### 1️⃣ Authentication Endpoints

#### Register
```http
POST /register
Content-Type: application/x-www-form-urlencoded

Body:
- name: string (required)
- email: string (required, email format)
- password: string (required, min: 6)
- password_confirmation: string (required)

Response (201):
{
  "user": {
    "id": 1,
    "name": "Athallah",
    "email": "athallah@example.com"
  },
  "token": "1|abc123..."
}
```

#### Login
```http
POST /login
Content-Type: application/x-www-form-urlencoded

Body:
- email: string (required)
- password: string (required)

Response (200):
{
  "user": {
    "id": 1,
    "name": "Athallah",
    "email": "athallah@example.com"
  },
  "token": "1|abc123..."
}
```

#### Logout
```http
POST /logout
Authorization: Bearer {token}

Response (200):
{
  "message": "Logged out"
}
```

### 2️⃣ Inventory Endpoints
**Note:** Semua endpoint inventory memerlukan autentikasi (Bearer Token)

#### Get All Inventories
```http
GET /inventories
Authorization: Bearer {token}

Response (200):
{
  "success": true,
  "data": [
    {
      "id": 1,
      "nama": "Laptop Dell XPS 15",
      "harga": 15000000,
      "jumlah": 5,
      "tanggal_masuk": "2024-01-15",
      "created_at": "2024-01-15T10:00:00.000000Z",
      "updated_at": "2024-01-15T10:00:00.000000Z"
    }
  ]
}
```

#### Create Inventory
```http
POST /inventories
Authorization: Bearer {token}
Content-Type: application/x-www-form-urlencoded

Body:
- nama: string (required)
- harga: integer (required, min: 0)
- jumlah: integer (required, min: 0)
- tanggal_masuk: string (required)

Response (201):
{
  "success": true,
  "message": "Inventory created successfully",
  "data": { ... }
}
```

#### Get Inventory Detail
```http
GET /inventories/{id}
Authorization: Bearer {token}

Response (200):
{
  "success": true,
  "data": { ... }
}
```

#### Update Inventory
```http
PUT /inventories/{id}
Authorization: Bearer {token}
Content-Type: application/x-www-form-urlencoded

Body:
- nama: string (optional)
- harga: integer (optional)
- jumlah: integer (optional)
- tanggal_masuk: string (optional)

Response (200):
{
  "success": true,
  "message": "Inventory updated successfully",
  "data": { ... }
}
```

#### Delete Inventory
```http
DELETE /inventories/{id}
Authorization: Bearer {token}

Response (200):
{
  "success": true,
  "message": "Inventory deleted successfully"
}
```

---

## 📂 Struktur Kode

### 1. **Helpers**

#### `api.dart`
Mengelola semua HTTP request (GET, POST, PUT, DELETE) dengan autentikasi Bearer token.

**Fungsi Utama:**
- `post()` - Mengirim POST request dengan token
- `get()` - Mengirim GET request dengan token
- `put()` - Mengirim PUT request dengan token
- `delete()` - Mengirim DELETE request dengan token
- `_returnResponse()` - Menangani response dan error berdasarkan status code

#### `api_url.dart`
Menyimpan semua URL endpoint API.

#### `user_info.dart`
Mengelola penyimpanan lokal menggunakan Shared Preferences untuk token dan user ID.

**Fungsi:**
- `setToken()` - Menyimpan token
- `getToken()` - Mengambil token
- `setUserID()` - Menyimpan user ID
- `getUserID()` - Mengambil user ID
- `logout()` - Menghapus semua data lokal

#### `app_exception.dart`
Custom exception classes untuk error handling yang lebih spesifik.

### 2. **Models**

#### `login.dart`
Model untuk response login API.
```dart
- token: String - Access token dari API
- userID: int - ID pengguna
- userEmail: String - Email pengguna
- userName: String - Nama pengguna
```

#### `register.dart`
Model untuk response register API.
```dart
- user: User object
- token: String - Access token
```

#### `inventory.dart`
Model untuk data inventaris.
```dart
- id: String - ID inventaris
- nama: String - Nama inventaris
- harga: int - Harga inventaris
- jumlah: int - Jumlah/stok
- tanggalMasuk: String - Tanggal masuk
```

**Method:**
- `fromJson()` - Parse JSON ke object
- `toJson()` - Convert object ke JSON

### 3. **BLoC (Business Logic Component)**

#### `login_bloc.dart`
**Fungsi:** `login(email, password)`
- Mengirim request login ke API
- Mengembalikan object Login dengan token dan user data

#### `register_bloc.dart`
**Fungsi:** `register(name, email, password)`
- Mengirim request registrasi ke API dengan password_confirmation
- Mengembalikan object Register dengan token

#### `logout_bloc.dart`
**Fungsi:** `logout()`
- Mengirim request logout ke API
- Menghapus token dari server

#### `inventory_bloc.dart`
Mengelola semua operasi CRUD inventaris.

**Fungsi:**
- `fetchInventory()` - Mengambil semua data inventaris dari API
- `addInventory(inventory)` - Menambah inventaris baru
- `updateInventory(inventory)` - Mengupdate inventaris berdasarkan ID
- `deleteInventory(id)` - Menghapus inventaris berdasarkan ID

### 4. **UI Pages**

#### `login_page.dart`
Halaman login dengan form email dan password.

**Widget:**
- `_emailTextField()` - Input email dengan validasi
- `_passwordTextField()` - Input password dengan obscure text
- `_buttonLogin()` - Tombol submit login
- `_submit()` - Logic untuk proses login dan simpan token
- `_menuRegistrasi()` - Link ke halaman register

#### `register_page.dart`
Halaman registrasi pengguna baru.

**Widget:**
- `_nameTextField()` - Input nama (min 3 karakter)
- `_emailTextField()` - Input email dengan validasi format
- `_passwordTextField()` - Input password (min 6 karakter)
- `_passwordKonfirmasiTextField()` - Input konfirmasi password
- `_buttonRegistrasi()` - Tombol submit
- `_submit()` - Logic registrasi dan redirect ke login

#### `inventory_page.dart`
Halaman daftar inventaris dengan ListView.

**Widget:**
- `ListInventory` - ListView builder untuk menampilkan list
- `ItemInventory` - Card item dengan gradient, icon, dan detail lengkap
- Floating Action Button untuk tambah inventaris
- Drawer dengan menu logout

**Features:**
- Tampilan card dengan gradient background
- Icon color-coded (💰 harga, 📦 stok, 📅 tanggal)
- Pull to refresh
- Navigation ke detail page

#### `inventory_detail.dart`
Halaman detail inventaris dengan tampilan card-based.

**Widget:**
- Hero header dengan gradient dan icon besar
- `_buildInfoCard()` - Card untuk setiap informasi dengan icon
- `_tombolHapusEdit()` - Tombol Edit dan Hapus
- `confirmHapus()` - Dialog konfirmasi hapus

**Features:**
- Gradient header dengan nama inventaris
- Info cards dengan icon color-coded
- Full-width action buttons dengan icon

#### `inventory_form.dart`
Form untuk tambah/edit inventaris.

**Widget:**
- `_namaTextField()` - Input nama inventaris
- `_hargaTextField()` - Input harga (number only)
- `_jumlahTextField()` - Input jumlah stok (number only)
- `_tanggalMasukTextField()` - Input tanggal (format: YYYY-MM-DD)
- `_buttonSubmit()` - Tombol simpan/ubah dengan loading indicator
- `simpan()` - Logic untuk create inventory
- `ubah()` - Logic untuk update inventory
- `isUpdate()` - Check apakah mode edit atau tambah

**Features:**
- Auto-fill data saat mode edit
- Form validation
- Loading state pada button
- Card-based design dengan icon

### 5. **Widgets**

#### `success_dialog.dart`
Dialog untuk menampilkan pesan sukses dengan callback.

#### `warning_dialog.dart`
Dialog untuk menampilkan pesan error/warning.

---

## 🎨 Desain UI

Aplikasi menggunakan **Material Design** dengan tema warna:
- **Primary Color:** Blue-Grey (`#607D8B`)
- **Accent Colors:** Green (harga), Blue (stok), Orange (tanggal)
- **Background:** Light Grey (`Colors.grey[50]`)

**Features:**
- Card-based layout dengan elevation dan rounded corners
- Gradient backgrounds untuk visual appeal
- Icon-based navigation dan information display
- Responsive spacing dan typography
- Loading indicators untuk better UX

---

## 🚀 Cara Menjalankan Aplikasi

### Prasyarat
- Flutter SDK (3.x atau lebih baru)
- Dart SDK
- Android Studio / VS Code
- Laravel API sudah running di `http://127.0.0.1:8000`

### Langkah-langkah

1. **Clone repository**
```bash
git clone <repository-url>
cd responsi_2_mobile_paket1_h1d023013
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Jalankan Laravel API**
```bash
cd path/to/laravel
php artisan serve
```

4. **Run aplikasi di Chrome (development)**
```bash
flutter run -d chrome --web-browser-flag "--disable-web-security"
```

5. **Run di Android Emulator/Device**
```bash
flutter run
```

---

## 📝 Catatan Penting

1. **Web Security:** Saat development di Chrome, gunakan flag `--disable-web-security` untuk mengizinkan CORS
2. **Token Management:** Token disimpan di Shared Preferences dan otomatis dikirim di setiap request
3. **Error Handling:** Aplikasi menangani berbagai status code (200, 201, 400, 401, 403, 422, 500)
4. **Form Validation:** Semua form memiliki validasi input sebelum submit

---

## 📄 Lisensi

Project ini dibuat untuk keperluan akademik - Responsi Pemrograman Mobile.

---

**Dibuat dengan ❤️ menggunakan Flutter & Laravel**
