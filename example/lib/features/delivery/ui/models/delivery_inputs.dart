import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:inputz/inputz.dart';
import 'package:inputz_example/common/models/input.dart';

part 'delivery_inputs.freezed.dart';

final _postalCodePattern = RegExp(r'^\d{2}-\d{3}$');
final _lockerCodePattern = RegExp(r'^[A-Z]{3}\d{2,3}[A-Z]?$');
final _taxIdPattern = RegExp(r'^\d{10}$');

@freezed
class const StreetInput(super.value, {super.status})
    extends Input<String>
    with _$StreetInput {
  @override
  StreetInput updated(String value) => copyWith(value: value, status: .dirty);

  @override
  List<Validator<String, String>> get validators => [
    FormBuilderValidators.required(),
  ];
}

@freezed
class const PostalCodeInput(super.value, {super.status})
    extends Input<String>
    with _$PostalCodeInput {
  @override
  PostalCodeInput updated(String value) =>
      copyWith(value: value, status: .dirty);

  @override
  List<Validator<String, String>> get validators => [
    FormBuilderValidators.required(),
    FormBuilderValidators.match(_postalCodePattern, errorText: 'Use 00-000'),
  ];
}

@freezed
class const CityInput(super.value, {super.status})
    extends Input<String>
    with _$CityInput {
  @override
  CityInput updated(String value) => copyWith(value: value, status: .dirty);

  @override
  List<Validator<String, String>> get validators => [
    FormBuilderValidators.required(),
  ];
}

@freezed
class const LockerCodeInput(super.value, {super.status})
    extends Input<String>
    with _$LockerCodeInput {
  @override
  LockerCodeInput updated(String value) =>
      copyWith(value: value, status: .dirty);

  @override
  List<Validator<String, String>> get validators => [
    FormBuilderValidators.required(),
    FormBuilderValidators.match(_lockerCodePattern, errorText: 'E.g. WAW01M'),
  ];
}

@freezed
class const TaxIdInput(super.value, {super.status})
    extends Input<String>
    with _$TaxIdInput {
  @override
  TaxIdInput updated(String value) => copyWith(value: value, status: .dirty);

  @override
  List<Validator<String, String>> get validators => [
    FormBuilderValidators.required(),
    FormBuilderValidators.match(_taxIdPattern, errorText: 'Use 10 digits'),
  ];
}
