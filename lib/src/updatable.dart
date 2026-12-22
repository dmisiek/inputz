/// @docImport 'package:inputz/src/inputz.dart';
library;

/// An input that updates its value and marks itself as dirty in one call.
///
/// Implement it in your app's base input; subclasses must return their own
/// type from [updated], which [ToDirty.toDirty] relies on.
abstract interface class Updatable<T> {
  /// Current value, provided by [Inputz].
  T get value;

  /// Returns a copy with [value], marked as dirty.
  Updatable<T> updated(T value);
}

/// Adds [toDirty] to every [Updatable] input.
extension ToDirty<I extends Updatable<Object?>> on I {
  /// Returns a dirty copy with the same value, e.g. to show errors on submit.
  I toDirty() => updated(value) as I;
}

/// Adds [withAdded], [withRemovedAt] and [withUpdatedAt] to every [Updatable]
/// list input.
extension UpdatableList<I extends Updatable<List<C>>, C> on I {
  /// Returns a dirty copy with [item] appended.
  I withAdded(C item) => updated([...value, item]) as I;

  /// Returns a dirty copy without the item at [index].
  I withRemovedAt(int index) => updated([...value]..removeAt(index)) as I;

  /// Returns a dirty copy with the item at [index] changed by [change].
  I withUpdatedAt(int index, C Function(C item) change) =>
      updated([...value]..[index] = change(value[index])) as I;
}
