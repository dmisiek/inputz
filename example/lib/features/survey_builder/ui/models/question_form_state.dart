import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:inputz/inputz.dart';
import 'package:inputz_example/common/models/input.dart';
import 'package:inputz_example/common/validators/validators.dart';
import 'package:inputz_example/l10n/l10n.dart';

part 'question_form_state.freezed.dart';

/// [id] keeps the question's card in place when another one is removed.
@freezed
abstract class QuestionFormState with _$QuestionFormState, InputzMixin {
  const factory({
    required int id,
    @Default(QuestionTextInput('')) QuestionTextInput text,
    @Default(AnswersInput([AnswerInput(''), AnswerInput('', id: 1)]))
    AnswersInput answers,
  }) = _QuestionFormState;

  const new _();

  /// The group and each answer in it, so both rules and texts count.
  @override
  List<Inputz<dynamic, dynamic>> get inputs => [
    text,
    answers,
    ...answers.value,
  ];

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
/// together. Each answer still validates its own text.
@freezed
class const AnswersInput(super.value, {super.status})
    extends Input<List<AnswerInput>>
    with _$AnswersInput {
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
}
