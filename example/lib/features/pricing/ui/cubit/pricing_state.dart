part of 'pricing_cubit.dart';

@freezed
abstract class PricingState with _$PricingState, InputzGroup {
  const factory({
    @Default(QuantityInput('1')) QuantityInput quantity,
    @Default(PriceInput('')) PriceInput unitPrice,
    @Default(PriceInput('')) PriceInput totalPrice,
    @Default(Submission<Result<String>>.initial())
    Submission<Result<String>> submission,
  }) = _PricingState;

  const new _();

  @override
  List<Validatable> get inputs => [quantity, unitPrice, totalPrice];

  /// Shows errors on untouched fields too.
  PricingState markAllAsDirty() => copyWith(
    quantity: quantity.toDirty(),
    unitPrice: unitPrice.toDirty(),
    totalPrice: totalPrice.toDirty(),
  );
}
