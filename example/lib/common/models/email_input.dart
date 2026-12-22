import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:inputz/inputz.dart';
import 'package:inputz_example/common/models/input.dart';

part 'email_input.freezed.dart';

@freezed
class const EmailInput(super.value, {super.status})
    extends Input<String>
    with _$EmailInput {
  @override
  EmailInput updated(String value) => copyWith(value: value, status: .dirty);

  @override
  List<Validator<String, String>> get validators => [
    FormBuilderValidators.required(),
    FormBuilderValidators.email(),
  ];
}
