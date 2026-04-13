import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qride_app/core/services/supabase_service.dart';
import 'package:qride_app/data/models/profile_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final authControllerProvider = StateNotifierProvider<AuthController, AsyncValue<ProfileModel?>>((ref) {
  return AuthController()..loadCurrentProfile();
});

class AuthController extends StateNotifier<AsyncValue<ProfileModel?>> {
  AuthController() : super(const AsyncValue.loading());

  SupabaseClient get _client => SupabaseService.client;

  Future<void> loadCurrentProfile() async {
    if (!SupabaseService.isInitialized) {
      state = const AsyncValue.data(null);
      return;
    }
    try {
      final user = _client.auth.currentUser;
      if (user == null) {
        state = const AsyncValue.data(null);
        return;
      }
      final profileData = await _client.from('profiles').select().eq('id', user.id).single();
      state = AsyncValue.data(ProfileModel.fromJson(profileData));
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> register({
    required String fullName,
    required String phone,
    required String email,
    required String password,
    required String role,
  }) async {
    if (!SupabaseService.isInitialized) {
      state = AsyncValue.error(
        Exception('Supabase is not configured. Add SUPABASE_URL and SUPABASE_ANON_KEY.'),
        StackTrace.current,
      );
      return;
    }
    state = const AsyncValue.loading();
    try {
      final authResponse = await _client.auth.signUp(email: email, password: password);
      final user = authResponse.user;
      if (user == null) {
        throw Exception('Unable to create account.');
      }
      await _client.from('profiles').upsert({
        'id': user.id,
        'full_name': fullName,
        'phone': phone,
        'email': email,
        'role': role,
      });
      await loadCurrentProfile();
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> login({required String email, required String password}) async {
    if (!SupabaseService.isInitialized) {
      state = AsyncValue.error(
        Exception('Supabase is not configured. Add SUPABASE_URL and SUPABASE_ANON_KEY.'),
        StackTrace.current,
      );
      return;
    }
    state = const AsyncValue.loading();
    try {
      await _client.auth.signInWithPassword(email: email, password: password);
      await loadCurrentProfile();
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> logout() async {
    if (!SupabaseService.isInitialized) {
      state = const AsyncValue.data(null);
      return;
    }
    await _client.auth.signOut();
    state = const AsyncValue.data(null);
  }

  Future<void> sendPasswordResetEmail(String email) async {
    if (!SupabaseService.isInitialized) {
      throw Exception('Supabase is not configured. Add SUPABASE_URL and SUPABASE_ANON_KEY.');
    }
    await _client.auth.resetPasswordForEmail(email.trim());
  }
}
