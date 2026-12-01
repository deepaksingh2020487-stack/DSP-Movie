import 'package:supabase_flutter/supabase_flutter.dart';
class AuthService {
 final _c = Supabase.instance.client;
 Future<void> signUp(String e,String p) async { await _c.auth.signUp(email:e,password:p); }
 Future<void> signIn(String e,String p) async { await _c.auth.signInWithPassword(email:e,password:p); }
 Future<void> signOut() => _c.auth.signOut();
}
