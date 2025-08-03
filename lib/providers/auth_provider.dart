import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthProvider with ChangeNotifier {
  final SupabaseClient supabase = Supabase.instance.client;

  User? _user;
  Map<String, dynamic>? _profile;

  User? get user => _user;
  Map<String, dynamic>? get profile => _profile;

  AuthProvider() {
    _user = supabase.auth.currentUser;
    if (_user != null) {
      fetchProfile();
    }
  }

  Future<void> signUp(String email, String password, String name) async {
    final res = await supabase.auth.signUp(email: email, password: password);
    final user = res.user;

    if (user != null) {
      _user = user;
      await supabase.from('profiles').insert({
        'user_id': user.id,
        'name': name,
        'role': 'student',
        'bio': '',
        'profile_picture': '',
      });
      await fetchProfile();
      notifyListeners();
    }
  }

  Future<void> signIn(String email, String password) async {
    final res = await supabase.auth.signInWithPassword(email: email, password: password);
    _user = res.user;
    await fetchProfile();
    notifyListeners();
  }

  Future<void> signOut() async {
    await supabase.auth.signOut();
    _user = null;
    _profile = null;
    notifyListeners();
  }

  Future<void> fetchProfile() async {
    if (_user == null) return;
    final res = await supabase
        .from('profiles')
        .select()
        .eq('user_id', _user!.id)
        .single();

    _profile = res;
    notifyListeners();
  }
}
