import 'package:flutter_bloc/flutter_bloc.dart';

class CreateActivityState {
  const CreateActivityState({
    required this.title,
    required this.groupType,
    required this.intent,
    required this.openGroup,
  });

  final String title;
  final String groupType;
  final String intent;
  final bool openGroup;

  CreateActivityState copyWith({
    String? title,
    String? groupType,
    String? intent,
    bool? openGroup,
  }) {
    return CreateActivityState(
      title: title ?? this.title,
      groupType: groupType ?? this.groupType,
      intent: intent ?? this.intent,
      openGroup: openGroup ?? this.openGroup,
    );
  }
}

class CreateActivityCubit extends Cubit<CreateActivityState> {
  CreateActivityCubit()
    : super(
        const CreateActivityState(
          title: 'Evening walk + street food',
          groupType: 'Small group',
          intent: 'Looking now',
          openGroup: true,
        ),
      );

  void setTitle(String title) => emit(state.copyWith(title: title));

  void setGroupType(String groupType) => emit(state.copyWith(groupType: groupType));

  void setIntent(String intent) => emit(state.copyWith(intent: intent));

  void setOpenGroup(bool openGroup) => emit(state.copyWith(openGroup: openGroup));
}
