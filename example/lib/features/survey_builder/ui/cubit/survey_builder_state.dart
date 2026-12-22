part of 'survey_builder_cubit.dart';

@freezed
class const SurveyBuilderState({
  final SurveyTitleInput title = const SurveyTitleInput(''),
  final QuestionsInput questions = const QuestionsInput([
    QuestionFormState(id: 0),
  ]),
  final Submission<Result<String>> submission = const .initial(),
}) with _$SurveyBuilderState, InputzGroup {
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
