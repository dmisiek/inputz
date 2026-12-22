import 'package:inputz/inputz.dart';
import 'package:material_ui/material_ui.dart';

/// A button disabled with a spinner while [submission] is pending.
class SubmitButton extends StatelessWidget {
  const new({required this.submission, required this.onPressed, super.key});

  final Submission<dynamic> submission;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: submission.isPending ? null : onPressed,
      child: submission.isPending
          ? const SizedBox.square(
              dimension: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : const Text('Submit'),
    );
  }
}
