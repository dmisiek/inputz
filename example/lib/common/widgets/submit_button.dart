import 'package:inputz/inputz.dart';
import 'package:material_ui/material_ui.dart';

/// A button disabled with a spinner while [submit] is pending.
class SubmitButton extends StatelessWidget {
  const new({required this.submit, required this.onPressed, super.key});

  final Submit<dynamic> submit;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: submit.isPending ? null : onPressed,
      child: submit.isPending
          ? const SizedBox.square(
              dimension: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : const Text('Submit'),
    );
  }
}
