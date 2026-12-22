part of 'survey_builder_cubit.dart';

@freezed
abstract class SurveyBuilderState with _$SurveyBuilderState, InputzMixin {
  const factory({
    @Default(SurveyTitleInput('')) SurveyTitleInput title,
    @Default(QuestionsInput([QuestionFormState(id: 0)]))
    QuestionsInput questions,
    @Default(Submit<Result<String>>.initial()) Submit<Result<String>> submit,
  }) = _SurveyBuilderState;

  const new _();

  /// Groups come with their children: the rules of a group and the texts
  /// inside it are both validated.
  @override
  List<Inputz<dynamic, dynamic>> get inputs => [
    title,
    questions,
    for (final question in questions.value) ...question.inputs,
  ];

  /// Shows errors on untouched fields too.
  SurveyBuilderState markAllAsDirty() => copyWith(
    title: title.toDirty(),
    questions: questions.updated([
      for (final question in questions.value) question.markAllAsDirty(),
    ]),
  );
}
