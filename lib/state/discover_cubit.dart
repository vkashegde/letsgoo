import 'package:flutter_bloc/flutter_bloc.dart';

class DiscoverState {
  const DiscoverState({required this.filterIndex, required this.intent});

  final int filterIndex;
  final String intent;

  DiscoverState copyWith({int? filterIndex, String? intent}) {
    return DiscoverState(
      filterIndex: filterIndex ?? this.filterIndex,
      intent: intent ?? this.intent,
    );
  }
}

class DiscoverCubit extends Cubit<DiscoverState> {
  DiscoverCubit() : super(const DiscoverState(filterIndex: 0, intent: 'Looking now'));

  void setFilter(int index) => emit(state.copyWith(filterIndex: index));

  void setIntent(String intent) => emit(state.copyWith(intent: intent));
}
