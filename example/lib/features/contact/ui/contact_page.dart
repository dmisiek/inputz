import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inputz_example/common/widgets/centered_content.dart';
import 'package:inputz_example/common/widgets/input_text_field.dart';
import 'package:inputz_example/common/widgets/submit_button.dart';
import 'package:inputz_example/features/contact/infrastructure/contact_repository.dart';
import 'package:inputz_example/features/contact/ui/cubit/contact_cubit.dart';
import 'package:material_ui/material_ui.dart';

class ContactPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ContactCubit(ContactRepository()),
      child: const _ContactView(),
    );
  }
}

class _ContactView extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<ContactCubit>();
    final state = cubit.state;

    return BlocListener<ContactCubit, ContactState>(
      listenWhen: (previous, current) => previous.submit != current.submit,
      listener: (context, state) {
        if (state.submit.result case final message?) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(message)));
        }
      },
      child: Scaffold(
        appBar: AppBar(title: const Text('Contact')),
        body: CenteredContent(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              InputTextField(
                input: state.name,
                label: 'Name',
                onChanged: (value) => cubit.handleEvent(.nameChanged(value)),
              ),
              const SizedBox(height: 16),
              InputTextField(
                input: state.message,
                label: 'Message',
                maxLines: 4,
                onChanged: (value) => cubit.handleEvent(.messageChanged(value)),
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
