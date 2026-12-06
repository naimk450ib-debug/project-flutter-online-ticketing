/// Metode login yang dipakai pengguna di halaman login (main.dart).
enum LoginMethod { email, google, apple, phone }

/// Penyimpanan sesi pengguna sederhana (global) agar nama pengguna
/// dari halaman login bisa dipakai di halaman lain (mis. Fasilitas).
class UserSession {
  UserSession._();

  static String userName = 'Pengguna';
  static LoginMethod method = LoginMethod.email;

  /// Informasi penumpang hanya ditampilkan bila login lewat email.
  /// Login lewat Google, Apple, atau Nomor HP tidak menampilkan
  /// bagian "Informasi Penumpang" di halaman fasilitas.
  static bool get showPassengerInfo => method == LoginMethod.email;

  static void loginWithEmail(String email) {
    final trimmed = email.trim();
    final rawName = trimmed.contains('@')
        ? trimmed.substring(0, trimmed.indexOf('@'))
        : trimmed;
    final cleaned = rawName.replaceAll(RegExp(r'[._\-]+'), ' ').trim();
    userName = cleaned.isEmpty
        ? 'Pengguna'
        : cleaned
              .split(' ')
              .where((w) => w.isNotEmpty)
              .map((w) => w[0].toUpperCase() + w.substring(1))
              .join(' ');
    method = LoginMethod.email;
  }

  static void loginWithProvider(LoginMethod provider) {
    method = provider;
    switch (provider) {
      case LoginMethod.google:
        userName = 'Pengguna Google';
        break;
      case LoginMethod.apple:
        userName = 'Pengguna Apple';
        break;
      case LoginMethod.phone:
        userName = 'Pengguna Nomor HP';
        break;
      case LoginMethod.email:
        userName = 'Pengguna';
        break;
    }
  }
}
