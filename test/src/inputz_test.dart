import 'package:flutter_test/flutter_test.dart';
import 'package:inputz/inputz.dart';

import '../helpers/count_input.dart';

void main() {
  test('is pure by default and hides error', () {
    const input = CountInput(null);
    expect(input.status, InputStatus.pure);
    expect(input.isPure, isTrue);
    expect(input.isDirty, isFalse);
    expect(input.error, CountError.required);
    expect(input.displayError, isNull);
    expect(input.isValid, isFalse);
    expect(input.isNotValid, isTrue);
  });

  test('shows error once dirty', () {
    final input = const CountInput(null).update(101);
    expect(input.value, 101);
    expect(input.isDirty, isTrue);
    expect(input.displayError, CountError.tooBig);
  });

  test('returns the first error', () {
    const input = CountInput(5, min: 10);
    expect(input.error, CountError.tooSmall);
  });

  test('has no error when valid', () {
    final input = const CountInput(5, max: 80).update(50);
    expect(input.isValid, isTrue);
    expect(input.displayError, isNull);
  });

  test('validators use the current fields', () {
    final input = const CountInput(50).copyWith(max: 10);
    expect(input.error, CountError.tooBig);
  });

  test('compares by value, status and fields', () {
    expect(const CountInput(5), const CountInput(5));
    expect(const CountInput(5), isNot(const CountInput(6)));
    expect(const CountInput(5), isNot(const CountInput(5).update(5)));
    expect(const CountInput(5), isNot(const CountInput(5).copyWith(max: 4)));
  });

  test('toDirty keeps the value and shows error', () {
    final input = const CountInput(101).toDirty();
    expect(input.value, 101);
    expect(input.isDirty, isTrue);
    expect(input.displayError, CountError.tooBig);
  });
}
