import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:inputz/inputz.dart';
import 'package:inputz_example/common/models/email_input.dart';
import 'package:inputz_example/features/delivery/infrastructure/delivery_payload.dart';
import 'package:inputz_example/features/delivery/infrastructure/delivery_repository.dart';
import 'package:inputz_example/features/delivery/ui/models/delivery_inputs.dart';
import 'package:inputz_example/features/delivery/ui/models/delivery_method.dart';

part 'delivery_cubit.freezed.dart';

part 'delivery_event.dart';

part 'delivery_state.dart';

class DeliveryCubit(final DeliveryRepository _repository)
    extends Cubit<DeliveryState> {
  this : super(const DeliveryState());

  void handleEvent(DeliveryEvent event) {
    switch (event) {
      case _DeliveryEmailChanged(:final value):
        emit(state.copyWith(email: state.email.update(value)));

      case _DeliveryMethodChanged(:final method):
        emit(state.copyWith(method: method));

      case _DeliveryStreetChanged(:final value):
        emit(state.copyWith(street: state.street.update(value)));

      case _DeliveryPostalCodeChanged(:final value):
        emit(state.copyWith(postalCode: state.postalCode.update(value)));

      case _DeliveryCityChanged(:final value):
        emit(state.copyWith(city: state.city.update(value)));

      case _DeliveryLockerCodeChanged(:final value):
        emit(state.copyWith(lockerCode: state.lockerCode.update(value)));

      case _DeliverySubmitted():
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
    final orderNumber = await _repository.order(
      email: state.email.value,
      payload: state.toPayload(),
    );
    if (isClosed) return;

    emit(
      state.copyWith(
        submit: .result('Order $orderNumber sent to ${state.email.value}'),
      ),
    );
  }
}

extension on DeliveryState {
  DeliveryPayload toPayload() => switch (method) {
    .courier => .courier(
      street: street.value,
      postalCode: postalCode.value,
      city: city.value,
    ),
    .parcelLocker => .parcelLocker(lockerCode: lockerCode.value),
    .pickup => const .pickup(),
  };
}
