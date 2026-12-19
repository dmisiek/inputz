part of 'delivery_cubit.dart';

@freezed
abstract class DeliveryState with _$DeliveryState, InputzMixin {
  const factory({
    @Default(EmailInput('')) EmailInput email,
    @Default(DeliveryMethod.courier) DeliveryMethod method,
    @Default(StreetInput('')) StreetInput street,
    @Default(PostalCodeInput('')) PostalCodeInput postalCode,
    @Default(CityInput('')) CityInput city,
    @Default(LockerCodeInput('')) LockerCodeInput lockerCode,
    @Default(Submit<String>.initial()) Submit<String> submit,
  }) = _DeliveryState;

  const new _();

  /// Inputs of other methods keep their values, but don't count.
  @override
  List<Inputz<dynamic, dynamic>> get inputs => [
    email,
    ...switch (method) {
      .courier => [street, postalCode, city],
      .parcelLocker => [lockerCode],
      .pickup => [],
    },
  ];

  /// Shows errors on untouched fields of the selected method only.
  DeliveryState markAllAsDirty() {
    final state = copyWith(email: email.toDirty());
    return switch (method) {
      .courier => state.copyWith(
        street: street.toDirty(),
        postalCode: postalCode.toDirty(),
        city: city.toDirty(),
      ),
      .parcelLocker => state.copyWith(lockerCode: lockerCode.toDirty()),
      .pickup => state,
    };
  }
}
