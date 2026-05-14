// lib/config/app_config.dart
// Semua konfigurasi app diambil dari sini
// Ganti nilai di file .env, bukan di sini

class AppConfig {
  // --- Telegram ---
  static const String botToken = String.fromEnvironment(
    'TELEGRAM_BOT_TOKEN',
    defaultValue: '',
  );
  static const String chatId = String.fromEnvironment(
    'TELEGRAM_CHAT_ID',
    defaultValue: '',
  );

  // --- Pterodactyl ---
  static const String pterodactylUrl = String.fromEnvironment(
    'PTERODACTYL_URL',
    defaultValue: '',
  );
  static const String pterodactylPort = String.fromEnvironment(
    'PTERODACTYL_PORT',
    defaultValue: '',
  );

  // Full URL Pterodactyl dengan port
  static String get pterodactylBaseUrl {
    if (pterodactylUrl.isEmpty) return '';
    if (pterodactylPort.isEmpty) return pterodactylUrl;
    return '$pterodactylUrl:$pterodactylPort';
  }

  // --- Supabase ---
  static const String supabaseUrl = String.fromEnvironment(
    'SUPABASE_URL',
    defaultValue: '',
  );
  static const String supabaseAnonKey = String.fromEnvironment(
    'SUPABASE_ANON_KEY',
    defaultValue: '',
  );
}
