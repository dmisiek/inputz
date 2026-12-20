part of 'delivery_cubit.dart';

@freezed
sealed class DeliveryEvent with _$DeliveryEvent {
  const factory emailChanged(String value) = _DeliveryEmailChanged;

  const factory methodChanged(DeliveryMethod method) = _DeliveryMethodChanged;

  const factory streetChanged(String value) = _DeliveryStreetChanged;

  const factory postalCodeChanged(String value) = _DeliveryPostalCodeChanged;

  const factory cityChanged(String value) = _DeliveryCityChanged;

  const factory lockerCodeChanged(String value) = _DeliveryLockerCodeChanged;

  const factory invoiceChanged({required bool enabled}) =
      _DeliveryInvoiceChanged;

  const factory taxIdChanged(String value) = _DeliveryTaxIdChanged;

  const factory submitted() = _DeliverySubmitted;
}
