# 🌐 Hologram Chat App — Flutter

Aplikasi chat dengan tampilan **hologram biru**, validasi via **Telegram Bot API**, dan chat backend **Supabase**.

---

## 📁 Struktur Project

```
lib/
├── main.dart
├── models/
│   └── chat_message.dart
├── screens/
│   ├── splash_screen.dart      ← Loading video
│   ├── login_screen.dart       ← Login + video + hologram BG
│   ├── dashboard_screen.dart   ← Menu: CHAT & LOCK
│   ├── chat_screen.dart        ← Chat ala WhatsApp
│   └── lock_screen.dart        ← Lock panel + PIN
└── widgets/
    └── hologram_background.dart
```

---

## ⚙️ Setup

### 1. Install Dependencies
```bash
flutter pub get
```

### 2. Konfigurasi Supabase
Di `lib/main.dart`, ganti:
```dart
url: 'YOUR_SUPABASE_URL',
anonKey: 'YOUR_SUPABASE_ANON_KEY',
```

### 3. Setup Telegram Bot
- Buat bot di [@BotFather](https://t.me/BotFather)
- Bot Token = **Key** yang dimasukkan saat login
- Username = Username Telegram kamu

### 4. Setup Supabase Table (untuk chat)
Buat table `messages` di Supabase:
```sql
CREATE TABLE messages (
  id uuid DEFAULT gen_random_uuid() PRIMARY KEY,
  username text NOT NULL,
  text text,
  type text DEFAULT 'text',
  created_at timestamp with time zone DEFAULT now()
);

-- Enable Realtime
ALTER TABLE messages REPLICA IDENTITY FULL;
```

### 5. Jalankan App
```bash
flutter run
```

---

## 🎬 Video Assets
Video dimuat langsung dari URL (tidak perlu download):
- **Splash/Loading**: `https://files.catbox.moe/0tfqug.mp4`
- **Login Background**: `https://files.catbox.moe/3z7bu7.mp4`

---

## 🚀 Fitur

| Fitur | Status |
|-------|--------|
| Splash screen video dengan auto-navigate | ✅ |
| Login dengan validasi Telegram Bot API | ✅ |
| Background hologram biru + grid | ✅ |
| Tombol volume mute/unmute video | ✅ |
| Animasi fade in/out semua halaman | ✅ |
| Dashboard dengan tombol CHAT & LOCK | ✅ |
| Chat UI ala WhatsApp | ✅ |
| Kirim teks, foto, file | ✅ |
| Lock panel dengan Edit Text + PIN | ✅ |
| Pesan sukses di Lock panel | ✅ |

---

## 📦 Dependencies Utama

- `video_player` — Memutar video
- `supabase_flutter` — Backend chat
- `http` — Validasi Telegram API
- `animate_do` — Animasi fade
- `image_picker` — Ambil foto
- `file_picker` — Pilih file
- `shared_preferences` — Simpan session

---

## 📝 Catatan

- Pastikan device/emulator ada **koneksi internet** (untuk load video dari URL)
- Untuk production, sebaiknya video disimpan di dalam app (`assets/videos/`)
- Integrasi Supabase Realtime bisa ditambahkan untuk chat live
