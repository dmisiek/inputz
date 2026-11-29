import 'package:flutter_test/flutter_test.dart';
import 'package:inputz/inputz.dart';

import '../helpers/count_input.dart';

class _FormState({
  required final CountInput count,
  required final CountInput limit,
  final bool hasLimit = true,
}) with InputzMixin {
  @override
  List<Inputz<dynamic, dynamic>> get inputs => [count, if (hasLimit) limit];
}

void main() {
  test('is pure and invalid when any input is invalid', () {
    final state = _FormState(
      count: const CountInput(1),
      limit: const CountInput(null),
    );
    expect(state.isPure, isTrue);
    expect(state.isDirty, isFalse);
    expect(state.isValid, isFalse);
    expect(state.isNotValid, isTrue);
  });

  test('ignores inputs not selected', () {
    final state = _FormState(
      count: const CountInput(1),
      limit: const CountInput(null).update(null),
      hasLimit: false,
    );
    expect(state.isValid, isTrue);
    expect(state.isPure, isTrue);
  });

  test('is dirty when any input is dirty', () {
    final state = _FormState(
      count: const CountInput(1).update(2),
      limit: const CountInput(3),
    );
    expect(state.isDirty, isTrue);
    expect(state.isValid, isTrue);
  });
}
