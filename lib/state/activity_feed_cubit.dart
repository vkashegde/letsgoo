import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/activity.dart';
import '../services/activity_repository.dart';

enum ActivityFeedStatus { idle, loading, success, failure }

class ActivityFeedState {
  const ActivityFeedState({
    required this.status,
    required this.trending,
    required this.matches,
    required this.repeats,
    this.error,
  });

  final ActivityFeedStatus status;
  final List<Activity> trending;
  final List<Activity> matches;
  final List<Activity> repeats;
  final String? error;

  ActivityFeedState copyWith({
    ActivityFeedStatus? status,
    List<Activity>? trending,
    List<Activity>? matches,
    List<Activity>? repeats,
    String? error,
  }) {
    return ActivityFeedState(
      status: status ?? this.status,
      trending: trending ?? this.trending,
      matches: matches ?? this.matches,
      repeats: repeats ?? this.repeats,
      error: error,
    );
  }
}

class ActivityFeedCubit extends Cubit<ActivityFeedState> {
  ActivityFeedCubit({required ActivityRepository repository})
      : _repository = repository,
        super(const ActivityFeedState(
          status: ActivityFeedStatus.idle,
          trending: [],
          matches: [],
          repeats: [],
        ));

  final ActivityRepository _repository;

  Future<void> load() async {
    emit(state.copyWith(status: ActivityFeedStatus.loading, error: null));
    try {
      final activities = await _repository.fetchActivities();
      final trending = activities.take(3).toList();
      final matches = activities.skip(3).take(4).toList();
      final repeats = activities.skip(7).take(3).toList();
      emit(state.copyWith(
        status: ActivityFeedStatus.success,
        trending: trending,
        matches: matches,
        repeats: repeats,
      ));
    } catch (error) {
      emit(state.copyWith(
        status: ActivityFeedStatus.failure,
        error: error.toString(),
      ));
    }
  }
}
