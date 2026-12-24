import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inputz_example/common/models/result.dart';
import 'package:inputz_example/common/widgets/centered_content.dart';
import 'package:inputz_example/common/widgets/input_text_field.dart';
import 'package:inputz_example/common/widgets/submit_button.dart';
import 'package:inputz_example/features/profile/infrastructure/profile_repository.dart';
import 'package:inputz_example/features/profile/ui/cubit/profile_cubit.dart';
import 'package:material_ui/material_ui.dart';

class ProfilePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ProfileCubit(ProfileRepository()),
      child: const _ProfileView(),
    );
  }
}

class _ProfileView extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<ProfileCubit>();
    final state = cubit.state;
    final enabled = !state.submission.isPending;

    return BlocListener<ProfileCubit, ProfileState>(
      listenWhen: (previous, current) =>
          previous.submission != current.submission,
      listener: (context, state) {
        if (state.submission.result case final result?) {
          final message = switch (result) {
            Ok(:final value) => value,
            Error() => 'Something went wrong, try again',
          };
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(message)));
        }
      },
      child: Scaffold(
        appBar: AppBar(title: const Text('Profile')),
        body: CenteredContent(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              InputTextField(
                input: state.name,
                label: 'Name',
                enabled: enabled,
                onChanged: (value) => cubit.handleEvent(.nameChanged(value)),
              ),
              const SizedBox(height: 8),
              SwitchListTile(
                contentPadding: .zero,
                title: const Text('Notify me by email'),
                value: state.notifyMe,
                onChanged: enabled
                    ? (value) =>
                          cubit.handleEvent(.notifyMeChanged(enabled: value))
                    : null,
              ),
              if (state.notifyMe)
                Padding(
                  padding: const .only(top: 8),
                  child: InputTextField(
                    input: state.email,
                    label: 'Email',
                    enabled: enabled,
                    keyboardType: TextInputType.emailAddress,
                    onChanged: (value) =>
                        cubit.handleEvent(.emailChanged(value)),
                  ),
                ),
              const SizedBox(height: 24),
              SubmitButton(
                submission: state.submission,
                onPressed: () => cubit.handleEvent(const .submitted()),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
