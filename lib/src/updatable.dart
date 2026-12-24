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
  I toDirty() => updated(value) as I;
}

/// Makes [toDirty] cover the items too on every [Updatable] list input whose
/// items are [Updatable] as well.
extension ToDirtyList<
  I extends Updatable<List<C>>,
  C extends Updatable<Object?>
>
    on I {
  /// Returns a dirty copy with all items dirty, e.g. to show errors on submit.
  I toDirty() => updated([for (final item in value) item.toDirty()]) as I;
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
