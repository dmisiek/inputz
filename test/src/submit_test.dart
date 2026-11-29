import 'package:flutter_test/flutter_test.dart';
import 'package:inputz/inputz.dart';

void main() {
  test('initial is neither pending nor has a result', () {
    const submit = Submit<int>.initial();
    expect(submit.isInitial, isTrue);
    expect(submit.isPending, isFalse);
    expect(submit.result, isNull);
  });

  test('pending is not initial and has no result', () {
    const submit = Submit<int>.pending();
    expect(submit.isPending, isTrue);
    expect(submit.isInitial, isFalse);
    expect(submit.result, isNull);
  });

  test('result holds the value', () {
    const submit = Submit<int>.result(1);
    expect(submit.result, 1);
    expect(submit.isInitial, isFalse);
    expect(submit.isPending, isFalse);
  });

  test('compares by type and result', () {
    expect(const Submit<int>.result(1), const Submit<int>.result(1));
    expect(const Submit<int>.result(1), isNot(const Submit<int>.result(2)));
    expect(const Submit<int>.initial(), const Submit<int>.initial());
    expect(const Submit<int>.initial(), isNot(const Submit<int>.pending()));
  });
}
