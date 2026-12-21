part of 'pricing_cubit.dart';

@freezed
abstract class PricingState with _$PricingState, InputzMixin {
  const factory({
    @Default(QuantityInput('1')) QuantityInput quantity,
    @Default(PriceInput('')) PriceInput unitPrice,
    @Default(PriceInput('')) PriceInput totalPrice,
    @Default(Submit<Result<String>>.initial()) Submit<Result<String>> submit,
  }) = _PricingState;

  const new _();

  @override
  List<Inputz<dynamic, dynamic>> get inputs => [
    quantity,
    unitPrice,
    totalPrice,
  ];

  /// Shows errors on untouched fields too.
  PricingState markAllAsDirty() => copyWith(
    quantity: quantity.toDirty(),
    unitPrice: unitPrice.toDirty(),
    totalPrice: totalPrice.toDirty(),
  );
}
