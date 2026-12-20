import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:inputz/inputz.dart';
import 'package:inputz_example/common/models/email_input.dart';
import 'package:inputz_example/features/profile/infrastructure/profile_repository.dart';
import 'package:inputz_example/features/profile/ui/models/profile_inputs.dart';

part 'profile_cubit.freezed.dart';

part 'profile_event.dart';

part 'profile_form_state.dart';

class ProfileCubit(final ProfileRepository _repository)
    extends Cubit<ProfileFormState> {
  this : super(const ProfileFormState());

  void handleEvent(ProfileEvent event) {
    switch (event) {
      case _ProfileNameChanged(:final value):
        emit(state.copyWith(name: state.name.update(value)));

      case _ProfileEmailChanged(:final value):
        emit(state.copyWith(email: state.email.update(value)));

      case _ProfileNotifyMeChanged(:final enabled):
        emit(state.copyWith(notifyMe: enabled));

      case _ProfileSubmitted():
        if (state.submit.isPending) return;

        if (state.isValid) {
          unawaited(_submit());
        } else {
          emit(state.markAllAsDirty());
        }
    }
  }

  Future<void> _submit() async {
    emit(state.copyWith(submit: const .pending()));
    await _repository.save(
      name: state.name.value,
      email: state.notifyMe ? state.email.value : null,
    );
    if (isClosed) return;

    emit(state.copyWith(submit: .result('Profile saved, ${state.name.value}')));
  }
}
