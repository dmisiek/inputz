import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:inputz/inputz.dart';
import 'package:inputz_example/features/contact/infrastructure/contact_repository.dart';
import 'package:inputz_example/features/contact/ui/models/contact_inputs.dart';

part 'contact_cubit.freezed.dart';

part 'contact_event.dart';

part 'contact_state.dart';

class ContactCubit(final ContactRepository _repository)
    extends Cubit<ContactState> {
  this : super(const ContactState());

  void handleEvent(ContactEvent event) {
    switch (event) {
      case _ContactNameChanged(:final value):
        emit(state.copyWith(name: state.name.update(value)));

      case _ContactMessageChanged(:final value):
        emit(state.copyWith(message: state.message.update(value)));

      case _ContactSubmitted():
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
    await _repository.send(
      name: state.name.value,
      message: state.message.value,
    );
    if (isClosed) return;

    emit(state.copyWith(submit: .result('Thanks, ${state.name.value}!')));
  }
}
