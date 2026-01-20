import 'package:supabase_flutter/supabase_flutter.dart';

final supabase = Supabase.instance.client;

/// Sign up with email and password
Future<String?> signUp(String email, String password) async {
  try {
    final response = await supabase.auth.signUp(
      email: email,
      password: password,
    );
    if (response.user != null) {
      return null; // success
    } else {
      return 'Signup failed';
    }
  } catch (e) {
    return e.toString();
  }
}

/// Sign in with email and password
Future<String?> signIn(String email, String password) async {
  try {
    final response = await supabase.auth.signInWithPassword(
      email: email,
      password: password,
    );
    if (response.user != null) {
      return null; // success
    } else {
      return 'Login failed';
    }
  } catch (e) {
    return e.toString();
  }
}

/// Sign out
Future<void> signOut() async {
  await supabase.auth.signOut();
}

/// Check if user is logged in
bool isLoggedIn() {
  return supabase.auth.currentSession != null;
}

/// Get current user
User? getCurrentUser() {
  return supabase.auth.currentUser;
}
