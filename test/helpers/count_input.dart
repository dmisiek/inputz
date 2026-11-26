import 'package:equatable/equatable.dart';
import 'package:inputz/inputz.dart';
import 'package:meta/meta.dart';

enum CountError { required, tooSmall, tooBig }

@immutable
class const CountInput(
  super.value, {
  super.status,
  final int min = 0,
  final int max = 100,
}) extends Input<int?, CountError> with Equatable {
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
  List<Validator<int?, CountError>> get validators => [
    (value) => value == null ? .required : null,
    (value) => value != null && value < min ? .tooSmall : null,
    (value) => value != null && value > max ? .tooBig : null,
  ];

  @override
  List<Object?> get props => [value, status, min, max];
}
