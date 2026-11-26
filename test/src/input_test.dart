import 'package:flutter_test/flutter_test.dart';
import 'package:inputz/inputz.dart';

import '../helpers/count_input.dart';

void main() {
  group('Input', () {
    test('is pure by default and hides error', () {
      const input = CountInput(null);
      expect(input.status, InputStatus.pure);
      expect(input.isPure, isTrue);
      expect(input.isDirty, isFalse);
      expect(input.error, CountError.required);
      expect(input.isValid, isFalse);
      expect(input.displayError, isNull);
    });

    test('copyWith to dirty shows error', () {
      final input = const CountInput(null)
          .copyWith(value: () => 101, status: .dirty);
      expect(input.isDirty, isTrue);
      expect(input.value, 101);
      expect(input.displayError, CountError.tooBig);
    });

    test('returns the first error', () {
      const input = CountInput(5, min: 10, max: 0);
      expect(input.error, CountError.tooSmall);
    });

    test('is valid within constraints', () {
      final input = const CountInput(5)
          .copyWith(value: () => 50, status: .dirty);
      expect(input.isValid, isTrue);
      expect(input.displayError, isNull);
    });

    test('copyWith keeps other fields', () {
      final input = const CountInput(
        5,
        min: 1,
      ).copyWith(value: () => 5, status: .dirty).copyWith(max: 4);
      expect(input.value, 5);
      expect(input.isDirty, isTrue);
      expect(input.min, 1);
      expect(input.max, 4);
      expect(input.error, CountError.tooBig);
    });

    test('copyWith can reset value to null', () {
      final input = const CountInput(5).copyWith(value: () => null);
      expect(input.value, isNull);
      expect(input.error, CountError.required);
    });

    test('subclass equality via Equatable', () {
      expect(const CountInput(5), const CountInput(5));
      expect(
        const CountInput(5),
        isNot(const CountInput(5).copyWith(value: () => 5, status: .dirty)),
      );
      expect(const CountInput(5), isNot(const CountInput(5).copyWith(max: 4)));
    });
  });
}
