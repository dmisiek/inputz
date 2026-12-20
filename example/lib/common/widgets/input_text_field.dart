import 'package:inputz_example/common/models/input.dart';
import 'package:material_ui/material_ui.dart';

/// A [TextField] showing the value and the error of a text [input].
///
/// Follows [input] also when its value is set by code, not typed.
class InputTextField extends StatefulWidget {
  const new({
    required this.input,
    required this.label,
    required this.onChanged,
    this.keyboardType,
    this.maxLines = 1,
    this.enabled = true,
    super.key,
  });

  final Input<String> input;
  final String label;
  final ValueChanged<String> onChanged;
  final TextInputType? keyboardType;
  final int? maxLines;
  final bool enabled;

  @override
  State<InputTextField> createState() => _InputTextFieldState();
}

class _InputTextFieldState extends State<InputTextField> {
  late final _controller = TextEditingController(text: widget.input.value);

  @override
  void didUpdateWidget(InputTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    final value = widget.input.value;
    if (_controller.text != value) {
      _controller.value = TextEditingValue(
        text: value,
        selection: TextSelection.collapsed(offset: value.length),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      onChanged: widget.onChanged,
      enabled: widget.enabled,
      keyboardType: widget.keyboardType,
      maxLines: widget.maxLines,
      decoration: InputDecoration(
        labelText: widget.label,
        errorText: widget.input.displayError,
        border: const OutlineInputBorder(),
      ),
    );
  }
}
