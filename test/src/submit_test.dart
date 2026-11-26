import 'package:flutter_test/flutter_test.dart';
import 'package:inputz/inputz.dart';

void main() {
  group('Submit', () {
    test('initial', () {
      const submit = Submit<int>.initial();
      expect(submit.isInitial, isTrue);
      expect(submit.isPending, isFalse);
      expect(submit.result, isNull);
    });

    test('pending', () {
      const submit = Submit<int>.pending();
      expect(submit.isPending, isTrue);
      expect(submit.isInitial, isFalse);
      expect(submit.result, isNull);
    });

    test('result', () {
      const submit = Submit<int>.result(1);
      expect(submit.result, 1);
      expect(submit.isInitial, isFalse);
      expect(submit.isPending, isFalse);
    });

    test('equality', () {
      expect(const Submit<int>.result(1), const Submit<int>.result(1));
      expect(const Submit<int>.result(1), isNot(const Submit<int>.result(2)));
      expect(const Submit<int>.initial(), const Submit<int>.initial());
      expect(const Submit<int>.initial(), isNot(const Submit<int>.pending()));
    });
  });
}
