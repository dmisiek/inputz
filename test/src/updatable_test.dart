import 'package:inputz/inputz.dart';
import 'package:test/test.dart';

import '../helpers/count_input.dart';

class _CountsInput extends Inputz<List<CountInput>, String>
    implements Updatable<List<CountInput>> {
  const _CountsInput(super.value, {super.status});

  @override
  _CountsInput updated(List<CountInput> value) =>
      _CountsInput(value, status: .dirty);

  @override
  List<Validator<List<CountInput>, String>> get validators => const [];
}

void main() {
  test('toDirty keeps the value and shows error', () {
    final input = const CountInput(101).toDirty();
    expect(input.value, 101);
    expect(input.isDirty, isTrue);
    expect(input.displayError, CountError.tooBig);
  });

  test('toDirty on a list input marks only the list dirty', () {
    final counts = const _CountsInput([CountInput(101)]).toDirty();
    expect(counts.isDirty, isTrue);
    expect(counts.value, const [CountInput(101)]);
  });

  group('list helpers', () {
    const counts = _CountsInput([CountInput(1), CountInput(2)]);

    test('withAdded appends an item and marks the list dirty', () {
      final changed = counts.withAdded(const CountInput(3));
      expect(changed.value, const [
        CountInput(1),
        CountInput(2),
        CountInput(3),
      ]);
      expect(changed.isDirty, isTrue);
      expect(counts.value, hasLength(2));
    });

    test('withRemovedAt drops the item and marks the list dirty', () {
      final changed = counts.withRemovedAt(0);
      expect(changed.value, const [CountInput(2)]);
      expect(changed.isDirty, isTrue);
      expect(counts.value, hasLength(2));
    });

    test('withUpdatedAt changes only the item and marks the list dirty', () {
      final changed = counts.withUpdatedAt(1, (count) => count.updated(5));
      expect(changed.value, [
        const CountInput(1),
        const CountInput(2).updated(5),
      ]);
      expect(changed.isDirty, isTrue);
      expect(counts.value[1], const CountInput(2));
    });

    test('withAllUpdated changes every item and marks the list dirty', () {
      final changed = counts.withAllUpdated((count) => count.updated(5));
      expect(changed.value, [
        const CountInput(1).updated(5),
        const CountInput(2).updated(5),
      ]);
      expect(changed.isDirty, isTrue);
      expect(counts.value, const [CountInput(1), CountInput(2)]);
    });

    test('withAllUpdated with toDirty shows the errors of the items', () {
      final changed = const _CountsInput([
        CountInput(101),
        CountInput(null),
      ]).withAllUpdated((count) => count.toDirty());
      expect(changed.isDirty, isTrue);
      expect(changed.value.map((count) => count.displayError), [
        CountError.tooBig,
        CountError.required,
      ]);
    });
  });
}
