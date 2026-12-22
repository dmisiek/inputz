import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:inputz/inputz.dart';
import 'package:inputz_example/common/models/email_input.dart';
import 'package:inputz_example/common/models/result.dart';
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
  this : super(const DeliveryState(details: .courier()));

  void handleEvent(DeliveryEvent event) {
    if (state.submission.isPending) return;

    switch (event) {
      case _EmailChanged(:final value):
        emit(state.copyWith(email: state.email.updated(value)));

      case _MethodChanged(:final method):
        if (method == state.details.method) return;
        emit(state.copyWith(details: .empty(method)));

      case _StreetChanged(:final value):
        _updateDetails<CourierFormState>(
          (details) => details.copyWith(street: details.street.updated(value)),
        );

      case _PostalCodeChanged(:final value):
        _updateDetails<CourierFormState>(
          (details) =>
              details.copyWith(postalCode: details.postalCode.updated(value)),
        );

      case _CityChanged(:final value):
        _updateDetails<CourierFormState>(
          (details) => details.copyWith(city: details.city.updated(value)),
        );

      case _LockerCodeChanged(:final value):
        _updateDetails<ParcelLockerFormState>(
          (details) =>
              details.copyWith(lockerCode: details.lockerCode.updated(value)),
        );

      case _InvoiceChanged(:final enabled):
        emit(state.copyWith(invoice: enabled));

      case _TaxIdChanged(:final value):
        emit(state.copyWith(taxId: state.taxId.updated(value)));

      case _Submitted():
        if (state.isValid) {
          unawaited(_submit());
        } else {
          emit(state.markAllAsDirty());
        }
    }
  }

  Future<void> _submit() async {
    final email = state.email.value;
    emit(state.copyWith(submission: const .pending()));

    try {
      final orderNumber = await _repository.order(
        email: email,
        payload: state.details.toPayload(),
        taxId: state.invoice ? state.taxId.value : null,
      );
      if (isClosed) return;

      emit(
        state.copyWith(
          submission: .completed(.ok('Order $orderNumber sent to $email')),
        ),
      );
    } on Exception catch (error) {
      if (isClosed) return;
      emit(state.copyWith(submission: .completed(.error(error))));
    }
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
