/// Fake backend: saving always succeeds after a short delay.
class ProfileRepository {
  Future<void> save({required String name, String? email}) async {
    await Future<void>.delayed(const Duration(seconds: 1));
  }
}
