part of 'survey_builder_cubit.dart';

/// `question` and `answer` are indexes in their lists.
@freezed
sealed class SurveyBuilderEvent with _$SurveyBuilderEvent {
  const factory titleChanged(String value) = _TitleChanged;

  const factory questionAdded() = _QuestionAdded;

  const factory questionRemoved(int question) = _QuestionRemoved;

  const factory questionTextChanged(int question, String value) =
      _QuestionTextChanged;

  const factory answerAdded(int question) = _AnswerAdded;

  const factory answerRemoved(int question, int answer) = _AnswerRemoved;

  const factory answerChanged(int question, int answer, String value) =
      _AnswerChanged;

  const factory submitted() = _Submitted;
}
