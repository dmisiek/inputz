import 'package:inputz/inputz.dart';
import 'package:test/test.dart';

import '../helpers/count_input.dart';

void main() {
  test('toDirty keeps the value and shows error', () {
    final input = const CountInput(101).toDirty();
    expect(input.value, 101);
    expect(input.isDirty, isTrue);
    expect(input.displayError, CountError.tooBig);
  });
}
