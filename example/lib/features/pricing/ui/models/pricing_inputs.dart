import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:inputz/inputz.dart';
import 'package:inputz_example/common/models/input.dart';

part 'pricing_inputs.freezed.dart';

@freezed
class const QuantityInput(super.value, {super.status})
    extends Input<String>
    with _$QuantityInput {
  @override
  QuantityInput updated(String value) => copyWith(value: value, status: .dirty);

  @override
  List<Validator<String, String>> get validators => [
    FormBuilderValidators.required(),
    FormBuilderValidators.integer(),
    FormBuilderValidators.min(1),
  ];
}

@freezed
class const PriceInput(super.value, {super.status})
    extends Input<String>
    with _$PriceInput {
  @override
  PriceInput updated(String value) => copyWith(value: value, status: .dirty);

  @override
  List<Validator<String, String>> get validators => [
    FormBuilderValidators.required(),
    FormBuilderValidators.float(),
    FormBuilderValidators.min(0),
  ];
}
