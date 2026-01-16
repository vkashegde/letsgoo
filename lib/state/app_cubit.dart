import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AppState {
  const AppState({
    required this.initialized,
    required this.onboardingSeen,
    required this.isAuthenticated,
  });

  final bool initialized;
  final bool onboardingSeen;
  final bool isAuthenticated;

  AppState copyWith({bool? initialized, bool? onboardingSeen, bool? isAuthenticated}) {
    return AppState(
      initialized: initialized ?? this.initialized,
      onboardingSeen: onboardingSeen ?? this.onboardingSeen,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
    );
  }
}

class AppCubit extends Cubit<AppState> {
  AppCubit({required SupabaseClient client, required SharedPreferences preferences})
    : _client = client,
      _preferences = preferences,
      super(const AppState(initialized: false, onboardingSeen: false, isAuthenticated: false)) {
    _authSubscription = _client.auth.onAuthStateChange.listen((event) {
      emit(state.copyWith(isAuthenticated: event.session != null));
    });
  }

  final SupabaseClient _client;
  final SharedPreferences _preferences;
  late final StreamSubscription<AuthState> _authSubscription;

  static const _onboardingKey = 'onboarding_seen';

  Future<void> initialize() async {
    final onboardingSeen = _preferences.getBool(_onboardingKey) ?? false;
    final session = _client.auth.currentSession;
    emit(
      state.copyWith(
        onboardingSeen: onboardingSeen,
        isAuthenticated: session != null,
        initialized: true,
      ),
    );
  }

  Future<void> markOnboardingSeen() async {
    await _preferences.setBool(_onboardingKey, true);
    emit(state.copyWith(onboardingSeen: true));
  }

  @override
  Future<void> close() async {
    await _authSubscription.cancel();
    return super.close();
  }
}
