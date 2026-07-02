// ⚠️  FILE INI ADALAH PLACEHOLDER
//
// JANGAN EDIT FILE INI SECARA MANUAL.
// File seharusnya di-generate oleh FlutterFire CLI:
//
//   1. Install FlutterFire CLI (jika belum):
//      dart pub global activate flutterfire_cli
//
//   2. Login ke Firebase (jika belum):
//      firebase login
//
//   3. Jalankan configure di root project:
//      flutterfire configure
//
//   4. Pilih platform: Android, iOS
//   5. File ini akan ter-generate otomatis dengan nilai yang benar.
//
// Setelah flutterfire configure berhasil, hapus file placeholder ini
// dan pastikan file yang ter-generate masuk ke .gitignore atau tidak
// mengandung secret yang tidak boleh publik.
//
// Dokumentasi: https://firebase.flutter.dev/docs/cli

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Konfigurasi Firebase default untuk tiap platform.
///
/// CATATAN: Nilai di bawah ini adalah PLACEHOLDER.
/// Jalankan `flutterfire configure` untuk mendapatkan nilai yang benar.
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError(
        'Platform Web belum dikonfigurasi. '
        'Jalankan flutterfire configure untuk setup.',
      );
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      default:
        throw UnsupportedError(
          'Platform ${defaultTargetPlatform.name} belum dikonfigurasi.',
        );
    }
  }

  // ── PLACEHOLDER VALUES — GANTI DENGAN flutterfire configure ──────────────

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'REPLACE_WITH_ANDROID_API_KEY',
    appId: 'REPLACE_WITH_ANDROID_APP_ID',
    messagingSenderId: 'REPLACE_WITH_MESSAGING_SENDER_ID',
    projectId: 'REPLACE_WITH_PROJECT_ID',
    storageBucket: 'REPLACE_WITH_STORAGE_BUCKET',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'REPLACE_WITH_IOS_API_KEY',
    appId: 'REPLACE_WITH_IOS_APP_ID',
    messagingSenderId: 'REPLACE_WITH_MESSAGING_SENDER_ID',
    projectId: 'REPLACE_WITH_PROJECT_ID',
    storageBucket: 'REPLACE_WITH_STORAGE_BUCKET',
    iosBundleId: 'com.ojoltala.ojekOnlineApp',
  );
}
