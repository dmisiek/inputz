part of 'delivery_cubit.dart';

@freezed
sealed class DeliveryEvent with _$DeliveryEvent {
  const factory emailChanged(String value) = _EmailChanged;

  const factory methodChanged(DeliveryMethod method) = _MethodChanged;

  const factory streetChanged(String value) = _StreetChanged;

  const factory postalCodeChanged(String value) = _PostalCodeChanged;

  const factory cityChanged(String value) = _CityChanged;

  const factory lockerCodeChanged(String value) = _LockerCodeChanged;

  const factory invoiceChanged({required bool enabled}) = _InvoiceChanged;

  const factory taxIdChanged(String value) = _TaxIdChanged;

  const factory submitted() = _Submitted;
}
