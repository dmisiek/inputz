enum PricingField { quantity, unitPrice, totalPrice }

/// Fills in the price the user didn't type from the other values.
class PricingCalculator {
  /// Returns both prices; one the calculator can't work out is left as is.
  ({String unitPrice, String totalPrice}) calc({
    required PricingField changedField,
    required String quantity,
    required String unitPrice,
    required String totalPrice,
  }) {
    final count = int.tryParse(quantity);
    var nextUnitPrice = unitPrice;
    var nextTotalPrice = totalPrice;
    switch (changedField) {
      case .unitPrice:
        nextTotalPrice = _totalPrice(count, unitPrice) ?? totalPrice;

      case .totalPrice:
        nextUnitPrice = _unitPrice(count, totalPrice) ?? unitPrice;

      case .quantity:
        final total = _totalPrice(count, unitPrice);
        if (total != null) {
          nextTotalPrice = total;
        } else {
          nextUnitPrice = _unitPrice(count, totalPrice) ?? unitPrice;
        }
    }

    return (unitPrice: nextUnitPrice, totalPrice: nextTotalPrice);
  }

  String? _totalPrice(int? quantity, String unitPrice) {
    final price = double.tryParse(unitPrice);
    if (quantity == null || price == null) return null;
    return _format(quantity * price);
  }

  String? _unitPrice(int? quantity, String totalPrice) {
    final price = double.tryParse(totalPrice);
    if (quantity == null || quantity <= 0 || price == null) return null;
    return _format(price / quantity);
  }

  String _format(double price) => price.toStringAsFixed(2);
}
