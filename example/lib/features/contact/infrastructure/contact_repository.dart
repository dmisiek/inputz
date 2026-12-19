/// Fake backend: sending always succeeds after a short delay.
class ContactRepository {
  Future<void> send({required String name, required String message}) async {
    await Future<void>.delayed(const Duration(seconds: 1));
  }
}
