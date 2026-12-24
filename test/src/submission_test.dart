import 'package:inputz/inputz.dart';
import 'package:test/test.dart';

void main() {
  test('initial is neither pending nor has a result', () {
    const submission = Submission<int>.initial();
    expect(submission.isInitial, isTrue);
    expect(submission.isPending, isFalse);
    expect(submission.isCompleted, isFalse);
    expect(submission.result, isNull);
  });

  test('pending is not initial and has no result', () {
    const submission = Submission<int>.pending();
    expect(submission.isPending, isTrue);
    expect(submission.isInitial, isFalse);
    expect(submission.isCompleted, isFalse);
    expect(submission.result, isNull);
  });

  test('completed holds the result', () {
    const submission = Submission<int>.completed(1);
    expect(submission.isCompleted, isTrue);
    expect(submission.result, 1);
    expect(submission.isInitial, isFalse);
    expect(submission.isPending, isFalse);
  });

  test('compares by type and result', () {
    // Tear-offs, as equal const instances are identical even without ==.
    const initial = Submission<int?>.initial;
    const pending = Submission<int?>.pending;
    const completed = Submission<int?>.completed;

    expect(initial(), initial());
    expect(completed(1), completed(1));
    expect(completed(1).hashCode, completed(1).hashCode);
    expect(completed(1), isNot(completed(2)));
    expect(initial(), isNot(pending()));
    expect(initial(), isNot(completed(null)));
  });

  test('compares a list result by its items', () {
    const completed = Submission<List<int>>.completed;
    expect(completed([1]), completed([1]));
    expect(completed([1]).hashCode, completed([1]).hashCode);
    expect(completed([1]), isNot(completed([2])));
  });

  test('prints its state and result', () {
    expect('${const Submission<int>.initial()}', 'Submission.initial()');
    expect('${const Submission<int>.pending()}', 'Submission.pending()');
    expect('${const Submission<int>.completed(1)}', 'Submission.completed(1)');
  });
}
