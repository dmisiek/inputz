/// Fake backend: saving always succeeds after a short delay.
class PricingRepository {
  Future<void> save({
    required int quantity,
    required double unitPrice,
    required double totalPrice,
  }) async {
    await Future<void>.delayed(const Duration(seconds: 1));
  }
}
