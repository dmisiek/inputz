import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inputz_example/common/widgets/centered_content.dart';
import 'package:inputz_example/common/widgets/input_text_field.dart';
import 'package:inputz_example/common/widgets/submit_button.dart';
import 'package:inputz_example/features/survey_builder/infrastructure/survey_repository.dart';
import 'package:inputz_example/features/survey_builder/ui/cubit/survey_builder_cubit.dart';
import 'package:inputz_example/features/survey_builder/ui/models/question_form_state.dart';
import 'package:material_ui/material_ui.dart';

class SurveyBuilderPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SurveyBuilderCubit(SurveyRepository()),
      child: const _SurveyBuilderView(),
    );
  }
}

class _SurveyBuilderView extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<SurveyBuilderCubit>();
    final state = cubit.state;

    return BlocListener<SurveyBuilderCubit, SurveyBuilderState>(
      listenWhen: (previous, current) => previous.submit != current.submit,
      listener: (context, state) {
        if (state.submit.result case final message?) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(message)));
        }
      },
      child: Scaffold(
        appBar: AppBar(title: const Text('Survey builder')),
        body: CenteredContent(
          child: ListView(
            padding: const .all(16),
            children: [
              InputTextField(
                input: state.title,
                label: 'Survey title',
                onChanged: (value) => cubit.handleEvent(.titleChanged(value)),
              ),
              const SizedBox(height: 16),
              // Keys keep each card's fields when one above is removed.
              for (final (index, question) in state.questions.value.indexed)
                Padding(
                  key: ValueKey(question.id),
                  padding: const .only(bottom: 16),
                  child: _QuestionFormView(index, question),
                ),
              if (state.questions.displayError case final error?)
                _GroupError(error),
              Align(
                alignment: .centerLeft,
                child: OutlinedButton.icon(
                  onPressed: () => cubit.handleEvent(const .questionAdded()),
                  icon: const Icon(Icons.add),
                  label: const Text('Add question'),
                ),
              ),
              const SizedBox(height: 24),
              SubmitButton(
                submit: state.submit,
                onPressed: () => cubit.handleEvent(const .submitted()),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuestionFormView extends StatelessWidget {
  const new(this.index, this.question);

  final int index;
  final QuestionFormState question;

  @override
  Widget build(BuildContext context) {
    final error = question.answers.displayError;

    return Column(
      crossAxisAlignment: .stretch,
      children: [
        Card(
          margin: .zero,
          shape: error == null
              ? null
              : RoundedRectangleBorder(
                  borderRadius: const .all(.circular(12)),
                  side: BorderSide(color: Theme.of(context).colorScheme.error),
                ),
          child: _QuestionCardContent(index, question),
        ),
        if (error != null) _GroupError(error),
      ],
    );
  }
}

class _QuestionCardContent extends StatelessWidget {
  const new(this.index, this.question);

  final int index;
  final QuestionFormState question;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SurveyBuilderCubit>();

    return Padding(
      padding: const .all(16),
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: InputTextField(
                  input: question.text,
                  label: 'Question ${index + 1}',
                  onChanged: (value) =>
                      cubit.handleEvent(.questionTextChanged(index, value)),
                ),
              ),
              IconButton(
                tooltip: 'Remove question',
                onPressed: () => cubit.handleEvent(.questionRemoved(index)),
                icon: const Icon(Icons.delete_outline),
              ),
            ],
          ),
          const SizedBox(height: 16),
          for (final (answerIndex, answer) in question.answers.value.indexed)
            Padding(
              key: ValueKey(answer.id),
              padding: const .only(bottom: 8),
              child: Row(
                children: [
                  Expanded(
                    child: InputTextField(
                      input: answer,
                      label: 'Answer ${answerIndex + 1}',
                      onChanged: (value) => cubit.handleEvent(
                        .answerChanged(index, answerIndex, value),
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Remove answer',
                    onPressed: () =>
                        cubit.handleEvent(.answerRemoved(index, answerIndex)),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
            ),
          Align(
            alignment: .centerLeft,
            child: TextButton.icon(
              onPressed: () => cubit.handleEvent(.answerAdded(index)),
              icon: const Icon(Icons.add),
              label: const Text('Add answer'),
            ),
          ),
        ],
      ),
    );
  }
}

/// The error of a group, shown under its items.
class _GroupError extends StatelessWidget {
  const new(this.error);

  final String error;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      // Lines up with the error text of the fields.
      padding: const .only(left: 12, top: 4, bottom: 8),
      child: Text(
        error,
        style: theme.textTheme.bodySmall?.copyWith(
          color: theme.colorScheme.error,
        ),
      ),
    );
  }
}
