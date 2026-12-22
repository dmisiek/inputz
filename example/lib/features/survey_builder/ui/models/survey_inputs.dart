import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:inputz/inputz.dart';
import 'package:inputz_example/common/models/input.dart';
import 'package:inputz_example/common/validators/validators.dart';
import 'package:inputz_example/features/survey_builder/ui/models/question_form_state.dart';
import 'package:inputz_example/l10n/l10n.dart';

part 'survey_inputs.freezed.dart';

@freezed
class const SurveyTitleInput(super.value, {super.status})
    extends Input<String>
    with _$SurveyTitleInput {
  @override
  SurveyTitleInput updated(String value) =>
      copyWith(value: value, status: .dirty);

  @override
  List<Validator<String, String>> get validators => [
    FormBuilderValidators.required(),
    FormBuilderValidators.maxLength(100),
  ];
}

/// A group of questions; its validity covers the inputs of each question
/// through [inputs].
@freezed
class const QuestionsInput(super.value, {super.status})
    extends Input<List<QuestionFormState>>
    with _$QuestionsInput, InputzGroup {
  @override
  QuestionsInput updated(List<QuestionFormState> value) =>
      copyWith(value: value, status: .dirty);

  @override
  List<Validator<List<QuestionFormState>, String>> get validators => [
    Validators.minItems(
      1,
      errorText: Translations.current.surveyQuestionsMinItems,
    ),
  ];

  @override
  List<Validatable> get inputs => value;
}
