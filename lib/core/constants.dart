import 'package:flutter/material.dart';

class AppConstants {
  // API
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';
  static const String postsEndpoint = '$baseUrl/posts';

  // App
  static const String appName = 'Mini News Reader';

  // ── Gen-Z Soft Palette ──────────────────────────────────────────────────
  static const Color primaryColor   = Color(0xFF6C63FF); // soft electric purple
  static const Color secondaryColor = Color(0xFFFF6B9D); // soft pink
  static const Color accentColor    = Color(0xFF4ECDC4); // mint teal
  static const Color backgroundColor = Color(0xFFF7F6FF); // ultra-light lavender
  static const Color cardColor      = Colors.white;
  static const Color textPrimary    = Color(0xFF2D2D3F);
  static const Color textSecondary  = Color(0xFF9B8FBB);
  static const Color favoriteColor  = Color(0xFFFF6B9D);

  static const List<Color> primaryGradient = [Color(0xFF6C63FF), Color(0xFFFF6B9D)];
  static const List<Color> cardGradient    = [Color(0xFFF0EEFF), Color(0xFFFFF0F7)];
}
