import 'package:equatable/equatable.dart';
import 'package:inputz/inputz.dart';
import 'package:meta/meta.dart';

enum CountError { required, tooSmall, tooBig }

@immutable
class CountInput extends Inputz<int?, CountError>
    with Equatable
    implements Updatable<int?> {
  const CountInput(super.value, {super.status, this.min = 0, this.max = 100});

  final int min;
  final int max;

  CountInput copyWith({
    int? Function()? value,
    InputStatus? status,
    int? min,
    int? max,
  }) => CountInput(
    value != null ? value() : this.value,
    status: status ?? this.status,
    min: min ?? this.min,
    max: max ?? this.max,
  );

  @override
  CountInput updated(int? value) =>
      copyWith(value: () => value, status: .dirty);

  @override
  List<Validator<int?, CountError>> get validators => [
    (value) => value == null ? .required : null,
    (value) => value != null && value < min ? .tooSmall : null,
    (value) => value != null && value > max ? .tooBig : null,
  ];

  @override
  List<Object?> get props => [value, status, min, max];
}
