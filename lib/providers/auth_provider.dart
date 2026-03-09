import 'package:flutter_riverpod/legacy.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});

class AuthState {
  final bool isAuthenticated;
  final bool isLoading;
  final String? error;

  AuthState({this.isAuthenticated = false, this.isLoading = false, this.error});

  AuthState copyWith({bool? isAuthenticated, bool? isLoading, String? error}) {
    return AuthState(
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(AuthState());

  final _storage = const FlutterSecureStorage();

  Future<void> login(String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);
    await Future.delayed(const Duration(seconds: 1)); // Mock API call
    if (email.isNotEmpty && password.isNotEmpty) {
      await _storage.write(key: 'isLoggedIn', value: 'true');
      state = state.copyWith(isAuthenticated: true, isLoading: false);
    } else {
      state = state.copyWith(
        isAuthenticated: false,
        isLoading: false,
        error: 'Email and password cannot be empty',
      );
      throw 'Email and password cannot be empty';
    }
  }

  Future<void> logout() async {
    state = state.copyWith(isLoading: true);
    await _storage.delete(key: 'isLoggedIn');
    state = state.copyWith(isAuthenticated: false, isLoading: false);
  }

  Future<void> checkAuthStatus() async {
    state = state.copyWith(isLoading: true);
    final isLoggedIn = await _storage.read(key: 'isLoggedIn');
    if (isLoggedIn == 'true') {
      state = state.copyWith(isAuthenticated: true, isLoading: false);
    } else {
      state = state.copyWith(isAuthenticated: false, isLoading: false);
    }
  }
}
