/// @docImport 'package:inputz/src/inputz.dart';
library;

/// An input that can return a dirty copy of itself with a new value.
///
/// Implement it in your inputs or in your app's base input. Each input must
/// return its own type from [updated]: the extensions below rely on it.
abstract interface class Updatable<T> {
  /// Current value, provided by [Inputz].
  T get value;

  /// Returns a copy with [value], marked as dirty.
  Updatable<T> updated(T value);
}

/// Adds [toDirty] to every [Updatable] input.
extension ToDirty<I extends Updatable<Object?>> on I {
  /// Returns a dirty copy with the same value, e.g. to show errors on submit.
  ///
  /// On a list input, [Updatable] items become dirty too, at any depth.
  I toDirty() {
    final value = this.value;
    if (value is! List<Object?>) return updated(value) as I;

    // toList keeps the item type, which a list literal would lose.
    final items = value.toList();
    for (final (index, item) in value.indexed) {
      if (item is Updatable<Object?>) items[index] = item.toDirty();
    }
    return updated(items) as I;
  }
}

/// Adds [withAdded], [withRemovedAt], [withUpdatedAt] and [withAllUpdated] to
/// every [Updatable] list input.
extension UpdatableList<I extends Updatable<List<C>>, C> on I {
  /// Returns a dirty copy with [item] appended.
  I withAdded(C item) => updated([...value, item]) as I;

  /// Returns a dirty copy without the item at [index].
  I withRemovedAt(int index) => updated([...value]..removeAt(index)) as I;

  /// Returns a dirty copy with the item at [index] changed by [change].
  I withUpdatedAt(int index, C Function(C item) change) =>
      updated([...value]..[index] = change(value[index])) as I;

  /// Returns a dirty copy with every item changed by [change].
  I withAllUpdated(C Function(C item) change) =>
      updated([for (final item in value) change(item)]) as I;
}
