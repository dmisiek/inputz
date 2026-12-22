import 'package:inputz/inputz.dart';
import 'package:test/test.dart';

import '../helpers/count_input.dart';

class _Form with InputzGroup {
  _Form(this.inputs);

  @override
  final List<Validatable> inputs;
}

/// A list input with its own rule; its items don't count.
class _CountsInput extends Inputz<List<CountInput>, String> {
  const _CountsInput(super.value, {super.status});

  @override
  List<Validator<List<CountInput>, String>> get validators => [
    (counts) => counts.length < 2 ? 'few' : null,
  ];
}

/// The same list input, but its items count too.
class _CountsGroup extends _CountsInput with InputzGroup {
  const _CountsGroup(super.value, {super.status});

  @override
  List<Validatable> get inputs => value;
}

void main() {
  const valid = CountInput(1);
  const invalid = CountInput(null);
  final dirty = valid.updated(2);

  test('is valid when all inputs are valid', () {
    expect(_Form([valid, valid]).isValid, isTrue);
    expect(_Form([valid, invalid]).isValid, isFalse);
    expect(_Form([valid, invalid]).isNotValid, isTrue);
  });

  test('is pure until any input is dirty', () {
    expect(_Form([valid, valid]).isPure, isTrue);
    expect(_Form([valid, dirty]).isPure, isFalse);
    expect(_Form([valid, dirty]).isDirty, isTrue);
  });

  test('checks nested form states', () {
    expect(
      _Form([
        valid,
        _Form([invalid]),
      ]).isValid,
      isFalse,
    );
    expect(
      _Form([
        valid,
        _Form([dirty]),
      ]).isDirty,
      isTrue,
    );
  });

  group('mixed into an input', () {
    test('is valid when its own rule and all items are valid', () {
      expect(const _CountsGroup([valid, valid]).isValid, isTrue);
      expect(const _CountsGroup([valid]).isValid, isFalse);
      expect(const _CountsGroup([valid, invalid]).isValid, isFalse);
    });

    test('is dirty when it or any item is dirty', () {
      expect(const _CountsGroup([valid]).isDirty, isFalse);
      expect(const _CountsGroup([valid], status: .dirty).isDirty, isTrue);
      expect(_CountsGroup([dirty]).isDirty, isTrue);
    });

    test('shows only its own error, once it is dirty itself', () {
      expect(_CountsGroup([dirty]).displayError, isNull);
      expect(const _CountsGroup([valid], status: .dirty).displayError, 'few');
      expect(const _CountsGroup([valid, invalid]).error, isNull);
    });
  });

  test('ignores the items of a list input that is not a group', () {
    final form = _Form([
      _CountsInput([invalid, dirty]),
    ]);
    expect(form.isValid, isTrue);
    expect(form.isPure, isTrue);
  });
}
