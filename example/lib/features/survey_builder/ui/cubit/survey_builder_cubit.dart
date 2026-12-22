import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:inputz/inputz.dart';
import 'package:inputz_example/common/models/result.dart';
import 'package:inputz_example/features/survey_builder/infrastructure/question_payload.dart';
import 'package:inputz_example/features/survey_builder/infrastructure/survey_repository.dart';
import 'package:inputz_example/features/survey_builder/ui/models/question_form_state.dart';
import 'package:inputz_example/features/survey_builder/ui/models/survey_inputs.dart';

part 'survey_builder_cubit.freezed.dart';

part 'survey_builder_event.dart';

part 'survey_builder_state.dart';

class SurveyBuilderCubit(final SurveyRepository _repository)
    extends Cubit<SurveyBuilderState> {
  this : super(const SurveyBuilderState());

  void handleEvent(SurveyBuilderEvent event) {
    if (state.submit.isPending) return;

    switch (event) {
      case _TitleChanged(:final value):
        emit(state.copyWith(title: state.title.updated(value)));

      case _QuestionAdded():
        _updateQuestions(
          (questions) => [
            ...questions,
            QuestionFormState(
              id: _nextId(questions.map((question) => question.id)),
            ),
          ],
        );

      case _QuestionRemoved(:final question):
        _updateQuestions((questions) => [...questions]..removeAt(question));

      case _QuestionTextChanged(:final question, :final value):
        _updateQuestion(
          question,
          (question) => question.copyWith(text: question.text.updated(value)),
        );

      case _AnswerAdded(:final question):
        _updateAnswers(
          question,
          (answers) => [
            ...answers,
            AnswerInput('', id: _nextId(answers.map((answer) => answer.id))),
          ],
        );

      case _AnswerRemoved(:final question, :final answer):
        _updateAnswers(question, (answers) => [...answers]..removeAt(answer));

      case _AnswerChanged(:final question, :final answer, :final value):
        _updateAnswers(
          question,
          (answers) => [...answers]..[answer] = answers[answer].updated(value),
        );

      case _Submitted():
        if (state.isValid) {
          unawaited(_submit());
        } else {
          emit(state.markAllAsDirty());
        }
    }
  }

  /// Changes go through the group's `updated`, so it turns dirty and shows
  /// its errors as soon as the list changes.
  void _updateQuestions(
    List<QuestionFormState> Function(List<QuestionFormState>) update,
  ) {
    emit(
      state.copyWith(
        questions: state.questions.updated(update(state.questions.value)),
      ),
    );
  }

  void _updateQuestion(
    int index,
    QuestionFormState Function(QuestionFormState) update,
  ) {
    _updateQuestions(
      (questions) => [...questions]..[index] = update(questions[index]),
    );
  }

  void _updateAnswers(
    int question,
    List<AnswerInput> Function(List<AnswerInput>) update,
  ) {
    _updateQuestion(
      question,
      (question) => question.copyWith(
        answers: question.answers.updated(update(question.answers.value)),
      ),
    );
  }

  Future<void> _submit() async {
    emit(state.copyWith(submit: const .pending()));

    try {
      await _repository.save(
        title: state.title.value,
        questions: [
          for (final question in state.questions.value) question.toPayload(),
        ],
      );
      if (isClosed) return;
      emit(state.copyWith(submit: const .result(.ok('Survey saved'))));
    } on Exception catch (error) {
      if (isClosed) return;
      emit(state.copyWith(submit: .result(.error(error))));
    }
  }
}

/// Ids only need to differ within one list.
int _nextId(Iterable<int> ids) => ids.fold(-1, math.max) + 1;

extension on QuestionFormState {
  QuestionPayload toPayload() => QuestionPayload(
    text: text.value,
    answers: [for (final answer in answers.value) answer.value],
  );
}
