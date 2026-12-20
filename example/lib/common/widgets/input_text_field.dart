import 'package:inputz_example/common/models/input.dart';
import 'package:material_ui/material_ui.dart';

/// A [TextFormField] showing the value and the error of a text [input].
class InputTextField extends StatelessWidget {
  const new({
    required this.input,
    required this.label,
    required this.onChanged,
    this.keyboardType,
    this.maxLines = 1,
    super.key,
  });

  final Input<String> input;
  final String label;
  final ValueChanged<String> onChanged;
  final TextInputType? keyboardType;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      initialValue: input.value,
      onChanged: onChanged,
      keyboardType: keyboardType,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        errorText: input.displayError,
        border: const OutlineInputBorder(),
      ),
    );
  }
}
