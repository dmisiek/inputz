import 'package:inputz/inputz.dart';
import 'package:test/test.dart';

void main() {
  test('initial is neither pending nor has a result', () {
    const submission = Submission<int>.initial();
    expect(submission.isInitial, isTrue);
    expect(submission.isPending, isFalse);
    expect(submission.result, isNull);
  });

  test('pending is not initial and has no result', () {
    const submission = Submission<int>.pending();
    expect(submission.isPending, isTrue);
    expect(submission.isInitial, isFalse);
    expect(submission.result, isNull);
  });

  test('completed holds the result', () {
    const submission = Submission<int>.completed(1);
    expect(submission.result, 1);
    expect(submission.isInitial, isFalse);
    expect(submission.isPending, isFalse);
  });

  test('compares by type and result', () {
    expect(
      const Submission<int>.completed(1),
      const Submission<int>.completed(1),
    );
    expect(
      const Submission<int>.completed(1),
      isNot(const Submission<int>.completed(2)),
    );
    expect(const Submission<int>.initial(), const Submission<int>.initial());
    expect(
      const Submission<int>.initial(),
      isNot(const Submission<int>.pending()),
    );
  });
}
