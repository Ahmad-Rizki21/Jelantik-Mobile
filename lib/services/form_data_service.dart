import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FormDataService {
  static final FormDataService _instance = FormDataService._internal();
  factory FormDataService() => _instance;
  FormDataService._internal();

  static const String _nikKey = 'saved_nik';
  static const String _namaKey = 'saved_nama';
  static const String _emailKey = 'saved_email';
  static const String _alamatKey = 'saved_alamat';
  static const String _teleponKey = 'saved_telepon';

  Future<void> saveFormData({
    String? nik,
    String? nama,
    String? email,
    String? alamat,
    String? telepon,
  }) async {
    // Add retry mechanism for SharedPreferences
    for (int attempt = 0; attempt < 3; attempt++) {
      try {
        final prefs = await SharedPreferences.getInstance();

        if (nik != null) await prefs.setString(_nikKey, nik);
        if (nama != null) await prefs.setString(_namaKey, nama);
        if (email != null) await prefs.setString(_emailKey, email);
        if (alamat != null) await prefs.setString(_alamatKey, alamat);
        if (telepon != null) await prefs.setString(_teleponKey, telepon);
        break; // Success, exit retry loop
      } catch (e) {
        if (attempt == 2) {
          // Final attempt failed
          debugPrint('Error saving form data after 3 attempts: $e');
          break;
        }
        // Wait before retry
        await Future.delayed(Duration(milliseconds: 100 * (attempt + 1)));
      }
    }
  }

  Future<Map<String, String?>> loadFormData() async {
    // Add retry mechanism for SharedPreferences
    for (int attempt = 0; attempt < 3; attempt++) {
      try {
        final prefs = await SharedPreferences.getInstance();

        return {
          'nik': prefs.getString(_nikKey),
          'nama': prefs.getString(_namaKey),
          'email': prefs.getString(_emailKey),
          'alamat': prefs.getString(_alamatKey),
          'telepon': prefs.getString(_teleponKey),
        };
      } catch (e) {
        if (attempt == 2) {
          // Final attempt failed, return empty data
          debugPrint('Error loading form data after 3 attempts: $e');
          return {
            'nik': null,
            'nama': null,
            'email': null,
            'alamat': null,
            'telepon': null,
          };
        }
        // Wait before retry
        await Future.delayed(Duration(milliseconds: 100 * (attempt + 1)));
      }
    }

    // Fallback return
    return {
      'nik': null,
      'nama': null,
      'email': null,
      'alamat': null,
      'telepon': null,
    };
  }

  Future<void> clearFormData() async {
    // Add retry mechanism for SharedPreferences
    for (int attempt = 0; attempt < 3; attempt++) {
      try {
        final prefs = await SharedPreferences.getInstance();

        await prefs.remove(_nikKey);
        await prefs.remove(_namaKey);
        await prefs.remove(_emailKey);
        await prefs.remove(_alamatKey);
        await prefs.remove(_teleponKey);
        break; // Success, exit retry loop
      } catch (e) {
        if (attempt == 2) {
          // Final attempt failed
          debugPrint('Error clearing form data after 3 attempts: $e');
          break;
        }
        // Wait before retry
        await Future.delayed(Duration(milliseconds: 100 * (attempt + 1)));
      }
    }
  }
}