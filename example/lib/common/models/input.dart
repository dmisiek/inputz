import 'package:flutter/foundation.dart';
import 'package:inputz/inputz.dart';

/// App-wide base input: `String` errors and `updated` for every input.
@immutable
abstract class const Input<T>(super.value, {super.status})
    extends Inputz<T, String>
    implements Updatable<T>;
