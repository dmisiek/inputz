import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inputz_example/common/models/result.dart';
import 'package:inputz_example/common/widgets/centered_content.dart';
import 'package:inputz_example/common/widgets/input_text_field.dart';
import 'package:inputz_example/common/widgets/submit_button.dart';
import 'package:inputz_example/features/pricing/infrastructure/pricing_repository.dart';
import 'package:inputz_example/features/pricing/ui/cubit/pricing_cubit.dart';
import 'package:material_ui/material_ui.dart';

class PricingPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PricingCubit(PricingRepository()),
      child: const _PricingView(),
    );
  }
}

class _PricingView extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<PricingCubit>();
    final state = cubit.state;
    final enabled = !state.submission.isPending;

    return BlocListener<PricingCubit, PricingState>(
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
        appBar: AppBar(title: const Text('Pricing')),
        body: CenteredContent(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              InputTextField(
                input: state.quantity,
                label: 'Quantity',
                enabled: enabled,
                keyboardType: TextInputType.number,
                onChanged: (value) =>
                    cubit.handleEvent(.quantityChanged(value)),
              ),
              const SizedBox(height: 16),
              InputTextField(
                input: state.unitPrice,
                label: 'Unit price',
                enabled: enabled,
                keyboardType: const .numberWithOptions(decimal: true),
                onChanged: (value) =>
                    cubit.handleEvent(.unitPriceChanged(value)),
              ),
              const SizedBox(height: 16),
              InputTextField(
                input: state.totalPrice,
                label: 'Total price',
                enabled: enabled,
                keyboardType: const .numberWithOptions(decimal: true),
                onChanged: (value) =>
                    cubit.handleEvent(.totalPriceChanged(value)),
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
