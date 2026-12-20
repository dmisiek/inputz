import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:inputz/inputz.dart';
import 'package:inputz_example/features/delivery/ui/models/delivery_inputs.dart';
import 'package:inputz_example/features/delivery/ui/models/delivery_method.dart';

part 'delivery_form_state.freezed.dart';

/// Inputs of the selected delivery method; other methods have none.
@freezed
sealed class DeliveryFormState with _$DeliveryFormState, InputzMixin {
  const factory courier({
    @Default(StreetInput('')) StreetInput street,
    @Default(PostalCodeInput('')) PostalCodeInput postalCode,
    @Default(CityInput('')) CityInput city,
  }) = CourierFormState;

  const factory parcelLocker({
    @Default(LockerCodeInput('')) LockerCodeInput lockerCode,
  }) = ParcelLockerFormState;

  const factory pickup() = PickupFormState;

  const new _();

  factory empty(DeliveryMethod method) => switch (method) {
    .courier => const .courier(),
    .parcelLocker => const .parcelLocker(),
    .pickup => const .pickup(),
  };

  DeliveryMethod get method => switch (this) {
    CourierFormState() => .courier,
    ParcelLockerFormState() => .parcelLocker,
    PickupFormState() => .pickup,
  };

  @override
  List<Inputz<dynamic, dynamic>> get inputs => switch (this) {
    final CourierFormState details => [
      details.street,
      details.postalCode,
      details.city,
    ],
    final ParcelLockerFormState details => [details.lockerCode],
    PickupFormState() => [],
  };

  /// Shows errors on untouched fields too.
  DeliveryFormState markAllAsDirty() => switch (this) {
    final CourierFormState details => details.copyWith(
      street: details.street.toDirty(),
      postalCode: details.postalCode.toDirty(),
      city: details.city.toDirty(),
    ),
    final ParcelLockerFormState details => details.copyWith(
      lockerCode: details.lockerCode.toDirty(),
    ),
    PickupFormState() => this,
  };
}
