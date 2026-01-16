import 'package:flutter_bloc/flutter_bloc.dart';

class AvailabilityState {
  const AvailabilityState({
    required this.radius,
    required this.matchNow,
    required this.notify,
  });

  final double radius;
  final bool matchNow;
  final bool notify;

  AvailabilityState copyWith({
    double? radius,
    bool? matchNow,
    bool? notify,
  }) {
    return AvailabilityState(
      radius: radius ?? this.radius,
      matchNow: matchNow ?? this.matchNow,
      notify: notify ?? this.notify,
    );
  }
}

class AvailabilityCubit extends Cubit<AvailabilityState> {
  AvailabilityCubit()
      : super(const AvailabilityState(radius: 4, matchNow: true, notify: true));

  void setRadius(double radius) => emit(state.copyWith(radius: radius));

  void setMatchNow(bool value) => emit(state.copyWith(matchNow: value));

  void setNotify(bool value) => emit(state.copyWith(notify: value));
}
