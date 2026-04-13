import 'package:qride_app/core/services/supabase_service.dart';

class AuthRemoteDataSource {
  Future<void> login(String email, String password) {
    return SupabaseService.client.auth.signInWithPassword(email: email, password: password);
  }
}
