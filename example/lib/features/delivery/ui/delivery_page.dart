import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inputz_example/common/widgets/centered_content.dart';
import 'package:inputz_example/common/widgets/input_text_field.dart';
import 'package:inputz_example/common/widgets/submit_button.dart';
import 'package:inputz_example/features/delivery/infrastructure/delivery_repository.dart';
import 'package:inputz_example/features/delivery/ui/cubit/delivery_cubit.dart';
import 'package:inputz_example/features/delivery/ui/models/delivery_method.dart';
import 'package:material_ui/material_ui.dart';

class DeliveryPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => DeliveryCubit(DeliveryRepository()),
      child: const _DeliveryView(),
    );
  }
}

class _DeliveryView extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<DeliveryCubit>();
    final state = cubit.state;

    return BlocListener<DeliveryCubit, DeliveryState>(
      listenWhen: (previous, current) => previous.submit != current.submit,
      listener: (context, state) {
        if (state.submit.result case final message?) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(message)));
        }
      },
      child: Scaffold(
        appBar: AppBar(title: const Text('Delivery')),
        body: CenteredContent(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              InputTextField(
                input: state.email,
                label: 'Email',
                keyboardType: TextInputType.emailAddress,
                onChanged: (value) => cubit.handleEvent(.emailChanged(value)),
              ),
              const SizedBox(height: 24),
              SegmentedButton<DeliveryMethod>(
                segments: [
                  for (final method in DeliveryMethod.values)
                    ButtonSegment(value: method, label: Text(method.label)),
                ],
                selected: {state.method},
                onSelectionChanged: (selection) =>
                    cubit.handleEvent(.methodChanged(selection.single)),
              ),
              const SizedBox(height: 24),
              // Keys stop one method's field from reusing another's text.
              ...switch (state.method) {
                .courier => [
                  InputTextField(
                    key: const ValueKey('street'),
                    input: state.street,
                    label: 'Street',
                    onChanged: (value) =>
                        cubit.handleEvent(.streetChanged(value)),
                  ),
                  const SizedBox(height: 16),
                  InputTextField(
                    key: const ValueKey('postalCode'),
                    input: state.postalCode,
                    label: 'Postal code',
                    keyboardType: TextInputType.number,
                    onChanged: (value) =>
                        cubit.handleEvent(.postalCodeChanged(value)),
                  ),
                  const SizedBox(height: 16),
                  InputTextField(
                    key: const ValueKey('city'),
                    input: state.city,
                    label: 'City',
                    onChanged: (value) =>
                        cubit.handleEvent(.cityChanged(value)),
                  ),
                ],
                .parcelLocker => [
                  InputTextField(
                    key: const ValueKey('lockerCode'),
                    input: state.lockerCode,
                    label: 'Locker code',
                    onChanged: (value) =>
                        cubit.handleEvent(.lockerCodeChanged(value)),
                  ),
                ],
                .pickup => [
                  const Text(
                    'Pick up your order in our store, no address needed.',
                  ),
                ],
              },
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

extension on DeliveryMethod {
  String get label => switch (this) {
    .courier => 'Courier',
    .parcelLocker => 'Parcel locker',
    .pickup => 'Pickup',
  };
}
