part of 'survey_builder_cubit.dart';

@freezed
abstract class SurveyBuilderState with _$SurveyBuilderState, InputzGroup {
  const factory({
    @Default(SurveyTitleInput('')) SurveyTitleInput title,
    @Default(QuestionsInput([QuestionFormState(id: 0)]))
    QuestionsInput questions,
    @Default(Submission<Result<String>>.initial())
    Submission<Result<String>> submission,
  }) = _SurveyBuilderState;

  const new _();

  /// The questions group brings each question's inputs along.
  @override
  List<Validatable> get inputs => [title, questions];

  /// Shows errors on untouched fields too.
  SurveyBuilderState markAllAsDirty() => copyWith(
    title: title.toDirty(),
    questions: questions.updated([
      for (final question in questions.value) question.markAllAsDirty(),
    ]),
  );
}
