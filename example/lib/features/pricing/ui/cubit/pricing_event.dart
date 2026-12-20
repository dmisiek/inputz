part of 'pricing_cubit.dart';

@freezed
sealed class PricingEvent with _$PricingEvent {
  const factory quantityChanged(String value) = _PricingQuantityChanged;

  const factory unitPriceChanged(String value) = _PricingUnitPriceChanged;

  const factory totalPriceChanged(String value) = _PricingTotalPriceChanged;

  const factory submitted() = _PricingSubmitted;
}
