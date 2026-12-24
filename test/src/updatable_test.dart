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

/// A list of list inputs.
class _GroupsInput extends Inputz<List<_CountsInput>, String>
    implements Updatable<List<_CountsInput>> {
  const _GroupsInput(super.value, {super.status});

  @override
  _GroupsInput updated(List<_CountsInput> value) =>
      _GroupsInput(value, status: .dirty);

  @override
  List<Validator<List<_CountsInput>, String>> get validators => const [];
}

/// A list of both inputs and form states.
class _MixedInputs extends Inputz<List<Validatable>, String>
    implements Updatable<List<Validatable>> {
  const _MixedInputs(super.value, {super.status});

  @override
  _MixedInputs updated(List<Validatable> value) =>
      _MixedInputs(value, status: .dirty);

  @override
  List<Validator<List<Validatable>, String>> get validators => const [];
}

class _Form with InputzGroup {
  const _Form(this.inputs);

  @override
  final List<Validatable> inputs;
}

void main() {
  test('toDirty keeps the value and shows error', () {
    final input = const CountInput(101).toDirty();
    expect(input.value, 101);
    expect(input.isDirty, isTrue);
    expect(input.displayError, CountError.tooBig);
  });

  test('toDirty on a list input marks the list and its items dirty', () {
    final counts = const _CountsInput([
      CountInput(101),
      CountInput(null),
    ]).toDirty();
    expect(counts.isDirty, isTrue);
    expect(counts.value.map((count) => count.value), [101, null]);
    expect(counts.value.map((count) => count.displayError), [
      CountError.tooBig,
      CountError.required,
    ]);
  });

  test('toDirty reaches the items of nested list inputs', () {
    const counts = _CountsInput([CountInput(101)]);
    final groups = const _GroupsInput([counts]).toDirty();
    expect(groups.isDirty, isTrue);
    expect(groups.value.single.isDirty, isTrue);
    expect(groups.value.single.value.single.displayError, CountError.tooBig);
  });

  test('toDirty marks only the updatable items of a mixed list', () {
    const form = _Form([CountInput(101)]);
    final mixed = const _MixedInputs([CountInput(101), form]).toDirty();
    expect(mixed.isDirty, isTrue);
    expect(mixed.value, [const CountInput(101).updated(101), same(form)]);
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
  });
}
