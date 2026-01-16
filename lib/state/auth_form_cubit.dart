import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthFormState {
  const AuthFormState({required this.isSignIn, required this.isLoading, this.error});

  final bool isSignIn;
  final bool isLoading;
  final String? error;

  AuthFormState copyWith({bool? isSignIn, bool? isLoading, String? error}) {
    return AuthFormState(
      isSignIn: isSignIn ?? this.isSignIn,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

class AuthFormCubit extends Cubit<AuthFormState> {
  AuthFormCubit({required SupabaseClient client})
    : _client = client,
      super(const AuthFormState(isSignIn: true, isLoading: false));

  final SupabaseClient _client;

  void toggleMode() {
    emit(state.copyWith(isSignIn: !state.isSignIn, error: null));
  }

  Future<void> submit({required String email, required String password}) async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      if (state.isSignIn) {
        await _client.auth.signInWithPassword(email: email, password: password);
      } else {
        await _client.auth.signUp(email: email, password: password);
      }
      emit(state.copyWith(isLoading: false));
    } on AuthException catch (error) {
      emit(state.copyWith(isLoading: false, error: error.message));
    } catch (_) {
      emit(state.copyWith(isLoading: false, error: 'Something went wrong.'));
    }
  }
}
