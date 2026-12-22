import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:inputz/inputz.dart';
import 'package:inputz_example/common/models/input.dart';
import 'package:inputz_example/common/validators/validators.dart';
import 'package:inputz_example/l10n/l10n.dart';

part 'question_form_state.freezed.dart';

/// [id] keeps the question's card in place when another one is removed.
@freezed
abstract class QuestionFormState with _$QuestionFormState, InputzGroup {
  const factory({
    required int id,
    @Default(QuestionTextInput('')) QuestionTextInput text,
    @Default(AnswersInput([AnswerInput(''), AnswerInput('', id: 1)]))
    AnswersInput answers,
  }) = _QuestionFormState;

  const new _();

  /// The answers group brings each answer along, so both its rules and the
  /// texts count.
  @override
  List<Validatable> get inputs => [text, answers];

  /// Shows errors on untouched fields too.
  QuestionFormState markAllAsDirty() => copyWith(
    text: text.toDirty(),
    answers: answers.updated([
      for (final answer in answers.value) answer.toDirty(),
    ]),
  );
}

@freezed
class const QuestionTextInput(super.value, {super.status})
    extends Input<String>
    with _$QuestionTextInput {
  @override
  QuestionTextInput updated(String value) =>
      copyWith(value: value, status: .dirty);

  @override
  List<Validator<String, String>> get validators => [
    FormBuilderValidators.required(),
  ];
}

/// [id] keeps the answer's field in place when another one is removed.
@freezed
class const AnswerInput(super.value, {super.status, final int id = 0})
    extends Input<String>
    with _$AnswerInput {
  @override
  AnswerInput updated(String value) => copyWith(value: value, status: .dirty);

  @override
  List<Validator<String, String>> get validators => [
    FormBuilderValidators.required(),
  ];
}

/// A group: its value is the answer inputs, its validators check them
/// together, and its validity covers each answer through [inputs].
@freezed
class const AnswersInput(super.value, {super.status})
    extends Input<List<AnswerInput>>
    with _$AnswersInput, InputzGroup {
  @override
  AnswersInput updated(List<AnswerInput> value) =>
      copyWith(value: value, status: .dirty);

  @override
  List<Validator<List<AnswerInput>, String>> get validators => [
    Validators.minItems(
      2,
      errorText: Translations.current.surveyAnswersMinItems,
    ),
    Validators.distinctTexts(
      (answer) => answer.value,
      errorText: Translations.current.surveyAnswersDistinct,
    ),
  ];

  @override
  List<Validatable> get inputs => value;
}
