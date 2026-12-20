import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:inputz/inputz.dart';
import 'package:inputz_example/common/models/email_input.dart';
import 'package:inputz_example/features/delivery/infrastructure/delivery_payload.dart';
import 'package:inputz_example/features/delivery/infrastructure/delivery_repository.dart';
import 'package:inputz_example/features/delivery/ui/models/delivery_form_state.dart';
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
        if (method == state.details.method) return;
        emit(state.copyWith(details: .empty(method)));

      case _DeliveryStreetChanged(:final value):
        _updateDetails<CourierFormState>(
          (details) => details.copyWith(street: details.street.update(value)),
        );

      case _DeliveryPostalCodeChanged(:final value):
        _updateDetails<CourierFormState>(
          (details) =>
              details.copyWith(postalCode: details.postalCode.update(value)),
        );

      case _DeliveryCityChanged(:final value):
        _updateDetails<CourierFormState>(
          (details) => details.copyWith(city: details.city.update(value)),
        );

      case _DeliveryLockerCodeChanged(:final value):
        _updateDetails<ParcelLockerFormState>(
          (details) =>
              details.copyWith(lockerCode: details.lockerCode.update(value)),
        );

      case _DeliveryInvoiceChanged(:final enabled):
        emit(state.copyWith(invoice: enabled));

      case _DeliveryTaxIdChanged(:final value):
        emit(state.copyWith(taxId: state.taxId.update(value)));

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
      payload: state.details.toPayload(),
      taxId: state.invoice ? state.taxId.value : null,
    );
    if (isClosed) return;

    emit(
      state.copyWith(
        submit: .result('Order $orderNumber sent to ${state.email.value}'),
      ),
    );
  }

  void _updateDetails<T extends DeliveryFormState>(
    DeliveryFormState Function(T details) update,
  ) {
    if (state.details case final T details) {
      emit(state.copyWith(details: update(details)));
    }
  }
}

extension on DeliveryFormState {
  DeliveryPayload toPayload() => switch (this) {
    CourierFormState(:final street, :final postalCode, :final city) => .courier(
      street: street.value,
      postalCode: postalCode.value,
      city: city.value,
    ),
    ParcelLockerFormState(:final lockerCode) => .parcelLocker(
      lockerCode: lockerCode.value,
    ),
    PickupFormState() => const .pickup(),
  };
}
