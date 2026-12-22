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
    if (state.submission.isPending) return;

    switch (event) {
      case _TitleChanged(:final value):
        emit(state.copyWith(title: state.title.updated(value)));

      case _QuestionAdded():
        final ids = state.questions.value.map((question) => question.id);
        emit(
          state.copyWith(
            questions: state.questions.withAdded(
              QuestionFormState(id: _nextId(ids)),
            ),
          ),
        );

      case _QuestionRemoved(:final question):
        emit(
          state.copyWith(questions: state.questions.withRemovedAt(question)),
        );

      case _QuestionTextChanged(:final question, :final value):
        emit(
          state.copyWith(
            questions: state.questions.withUpdatedAt(
              question,
              (e) => e.copyWith(text: e.text.updated(value)),
            ),
          ),
        );

      case _AnswerAdded(:final question):
        _updateAnswers(
          question,
          (answers) => answers.withAdded(
            AnswerInput(
              '',
              id: _nextId(answers.value.map((answer) => answer.id)),
            ),
          ),
        );

      case _AnswerRemoved(:final question, :final answer):
        _updateAnswers(question, (answers) => answers.withRemovedAt(answer));

      case _AnswerChanged(:final question, :final answer, :final value):
        _updateAnswers(
          question,
          (answers) => answers.withUpdatedAt(answer, (e) => e.updated(value)),
        );

      case _Submitted():
        if (state.isValid) {
          unawaited(_submit());
        } else {
          emit(state.markAllAsDirty());
        }
    }
  }

  void _updateAnswers(
    int question,
    AnswersInput Function(AnswersInput answers) update,
  ) {
    emit(
      state.copyWith(
        questions: state.questions.withUpdatedAt(
          question,
          (question) => question.copyWith(answers: update(question.answers)),
        ),
      ),
    );
  }

  Future<void> _submit() async {
    emit(state.copyWith(submission: const .pending()));

    try {
      await _repository.save(
        title: state.title.value,
        questions: [
          for (final question in state.questions.value) question.toPayload(),
        ],
      );
      if (isClosed) return;
      emit(state.copyWith(submission: const .completed(.ok('Survey saved'))));
    } on Exception catch (error) {
      if (isClosed) return;
      emit(state.copyWith(submission: .completed(.error(error))));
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
