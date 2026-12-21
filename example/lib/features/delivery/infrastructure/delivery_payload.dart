import 'package:freezed_annotation/freezed_annotation.dart';

part 'delivery_payload.freezed.dart';

/// Data needed by each delivery method.
@freezed
sealed class DeliveryPayload with _$DeliveryPayload {
  const factory courier({
    required String street,
    required String postalCode,
    required String city,
  }) = CourierPayload;

  const factory parcelLocker({required String lockerCode}) =
      ParcelLockerPayload;

  const factory pickup() = PickupPayload;
}
