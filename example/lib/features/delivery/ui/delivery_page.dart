import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inputz_example/common/models/result.dart';
import 'package:inputz_example/common/widgets/centered_content.dart';
import 'package:inputz_example/common/widgets/input_text_field.dart';
import 'package:inputz_example/common/widgets/submit_button.dart';
import 'package:inputz_example/features/delivery/infrastructure/delivery_repository.dart';
import 'package:inputz_example/features/delivery/ui/cubit/delivery_cubit.dart';
import 'package:inputz_example/features/delivery/ui/models/delivery_form_state.dart';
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
    final enabled = !state.submission.isPending;

    return BlocListener<DeliveryCubit, DeliveryState>(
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
        appBar: AppBar(title: const Text('Delivery')),
        body: CenteredContent(
          child: ListView(
            padding: const .all(16),
            children: [
              InputTextField(
                input: state.email,
                label: 'Email',
                enabled: enabled,
                keyboardType: .emailAddress,
                onChanged: (value) => cubit.handleEvent(.emailChanged(value)),
              ),
              const SizedBox(height: 24),
              SegmentedButton<DeliveryMethod>(
                segments: [
                  for (final method in DeliveryMethod.values)
                    ButtonSegment(value: method, label: Text(method.label)),
                ],
                selected: {state.details.method},
                onSelectionChanged: enabled
                    ? (selection) =>
                          cubit.handleEvent(.methodChanged(selection.single))
                    : null,
              ),
              const SizedBox(height: 24),
              switch (state.details) {
                final CourierFormState details => _CourierFormView(
                  details,
                  enabled: enabled,
                  onEvent: cubit.handleEvent,
                ),
                final ParcelLockerFormState details => _ParcelLockerFormView(
                  details,
                  enabled: enabled,
                  onEvent: cubit.handleEvent,
                ),
                PickupFormState() => const Text(
                  'Pick up your order in our store, no address needed.',
                ),
              },
              const SizedBox(height: 16),
              SwitchListTile(
                contentPadding: .zero,
                title: const Text('I need an invoice'),
                value: state.invoice,
                onChanged: enabled
                    ? (value) =>
                          cubit.handleEvent(.invoiceChanged(enabled: value))
                    : null,
              ),
              if (state.invoice)
                Padding(
                  padding: const .only(top: 16),
                  child: InputTextField(
                    input: state.taxId,
                    label: 'Tax ID',
                    enabled: enabled,
                    keyboardType: .number,
                    onChanged: (value) =>
                        cubit.handleEvent(.taxIdChanged(value)),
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

class _CourierFormView extends StatelessWidget {
  const new(this.details, {required this.enabled, required this.onEvent});

  final CourierFormState details;
  final bool enabled;
  final void Function(DeliveryEvent event) onEvent;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InputTextField(
          input: details.street,
          label: 'Street',
          enabled: enabled,
          onChanged: (value) => onEvent(.streetChanged(value)),
        ),
        const SizedBox(height: 16),
        InputTextField(
          input: details.postalCode,
          label: 'Postal code',
          enabled: enabled,
          keyboardType: TextInputType.number,
          onChanged: (value) => onEvent(.postalCodeChanged(value)),
        ),
        const SizedBox(height: 16),
        InputTextField(
          input: details.city,
          label: 'City',
          enabled: enabled,
          onChanged: (value) => onEvent(.cityChanged(value)),
        ),
      ],
    );
  }
}

class _ParcelLockerFormView extends StatelessWidget {
  const new(this.details, {required this.enabled, required this.onEvent});

  final ParcelLockerFormState details;
  final bool enabled;
  final void Function(DeliveryEvent event) onEvent;

  @override
  Widget build(BuildContext context) {
    return InputTextField(
      input: details.lockerCode,
      label: 'Locker code',
      enabled: enabled,
      onChanged: (value) => onEvent(.lockerCodeChanged(value)),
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
