import 'package:qride_app/core/constants/env.dart';

class AppConstants {
  static const String appName = 'QRide';
  static const String supabaseUrl = Env.supabaseUrl;
  static const String supabaseAnonKey = Env.supabaseAnonKey;
  static const String googleMapsApiKey = Env.googleMapsApiKey;

  static bool get hasGoogleMapsKey => googleMapsApiKey.trim().isNotEmpty;
}
