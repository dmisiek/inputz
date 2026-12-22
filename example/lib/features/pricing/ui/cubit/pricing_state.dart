part of 'pricing_cubit.dart';

@freezed
class const PricingState({
  final QuantityInput quantity = const QuantityInput('1'),
  final PriceInput unitPrice = const PriceInput(''),
  final PriceInput totalPrice = const PriceInput(''),
  final Submission<Result<String>> submission = const .initial(),
}) with _$PricingState, InputzGroup {
  @override
  List<Validatable> get inputs => [quantity, unitPrice, totalPrice];

  /// Shows errors on untouched fields too.
  PricingState markAllAsDirty() => copyWith(
    quantity: quantity.toDirty(),
    unitPrice: unitPrice.toDirty(),
    totalPrice: totalPrice.toDirty(),
  );
}
