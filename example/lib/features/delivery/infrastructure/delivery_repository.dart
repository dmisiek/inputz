import 'package:inputz_example/features/delivery/infrastructure/delivery_payload.dart';

/// Fake backend: ordering always succeeds after a short delay.
class DeliveryRepository {
  /// Returns the order number.
  Future<String> order({
    required String email,
    required DeliveryPayload payload,
    String? taxId,
  }) async {
    await Future<void>.delayed(const Duration(seconds: 1));
    return 'ORD-${DateTime.now().millisecondsSinceEpoch % 100000}';
  }
}
