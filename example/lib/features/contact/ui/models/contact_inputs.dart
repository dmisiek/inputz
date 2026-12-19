import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:inputz/inputz.dart';
import 'package:inputz_example/common/models/input.dart';

part 'contact_inputs.freezed.dart';

@freezed
class const NameInput(super.value, {super.status})
    extends Input<String>
    with _$NameInput {
  @override
  NameInput update(String value) => copyWith(value: value, status: .dirty);

  @override
  List<Validator<String, String>> get validators => [
    FormBuilderValidators.required(),
    FormBuilderValidators.maxLength(50),
  ];
}

@freezed
class const MessageInput(super.value, {super.status, final int minLength = 10})
    extends Input<String>
    with _$MessageInput {
  @override
  MessageInput update(String value) => copyWith(value: value, status: .dirty);

  @override
  List<Validator<String, String>> get validators => [
    FormBuilderValidators.required(),
    FormBuilderValidators.minLength(minLength),
  ];
}
