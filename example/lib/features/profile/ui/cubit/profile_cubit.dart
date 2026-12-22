import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:inputz/inputz.dart';
import 'package:inputz_example/common/models/email_input.dart';
import 'package:inputz_example/common/models/result.dart';
import 'package:inputz_example/features/profile/infrastructure/profile_repository.dart';
import 'package:inputz_example/features/profile/ui/models/profile_inputs.dart';

part 'profile_cubit.freezed.dart';

part 'profile_event.dart';

part 'profile_state.dart';

class ProfileCubit(final ProfileRepository _repository)
    extends Cubit<ProfileState> {
  this : super(const ProfileState());

  void handleEvent(ProfileEvent event) {
    if (state.submission.isPending) return;

    switch (event) {
      case _NameChanged(:final value):
        emit(state.copyWith(name: state.name.updated(value)));

      case _EmailChanged(:final value):
        emit(state.copyWith(email: state.email.updated(value)));

      case _NotifyMeChanged(:final enabled):
        emit(state.copyWith(notifyMe: enabled));

      case _Submitted():
        if (state.isValid) {
          unawaited(_submit());
        } else {
          emit(state.markAllAsDirty());
        }
    }
  }

  Future<void> _submit() async {
    final name = state.name.value;
    emit(state.copyWith(submission: const .pending()));

    try {
      await _repository.save(
        name: name,
        email: state.notifyMe ? state.email.value : null,
      );
      if (isClosed) return;
      emit(state.copyWith(submission: .completed(.ok('Profile saved, $name'))));
    } on Exception catch (error) {
      if (isClosed) return;
      emit(state.copyWith(submission: .completed(.error(error))));
    }
  }
}
