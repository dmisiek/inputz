part of 'pricing_cubit.dart';

@freezed
sealed class PricingEvent with _$PricingEvent {
  const factory quantityChanged(String value) = _QuantityChanged;

  const factory unitPriceChanged(String value) = _UnitPriceChanged;

  const factory totalPriceChanged(String value) = _TotalPriceChanged;

  const factory submitted() = _Submitted;
}
