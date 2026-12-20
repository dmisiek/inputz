part of 'survey_builder_cubit.dart';

/// `question` and `answer` are indexes in their lists.
@freezed
sealed class SurveyBuilderEvent with _$SurveyBuilderEvent {
  const factory titleChanged(String value) = _SurveyTitleChanged;

  const factory questionAdded() = _SurveyQuestionAdded;

  const factory questionRemoved(int question) = _SurveyQuestionRemoved;

  const factory questionTextChanged(int question, String value) =
      _SurveyQuestionTextChanged;

  const factory answerAdded(int question) = _SurveyAnswerAdded;

  const factory answerRemoved(int question, int answer) = _SurveyAnswerRemoved;

  const factory answerChanged(int question, int answer, String value) =
      _SurveyAnswerChanged;

  const factory submitted() = _SurveySubmitted;
}
