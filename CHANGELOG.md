# Changelog

## 0.1.0

Initial release.

- `Inputz<T, E>`: base class for a form input with a single constructor, a `value`, an
  `InputStatus` (`pure`/`dirty`) and a list of `validators`
- `error`, `displayError`, `isValid`, `isNotValid`, `isPure`, `isDirty`
- `Validator<T, E>`: a plain function, compatible with form_builder_validators
- `Updatable<T>`: optional interface for a single `updated(value)` that marks the input as dirty
- `toDirty()` extension for `Updatable` inputs
- `withAdded`, `withRemovedAt` and `withUpdatedAt` extensions for `Updatable` list inputs, which
  mark the list as dirty
- `InputzMixin`: validity and dirtiness of the selected inputs in a form state
- `Submit<T>`: submission state (`initial`, `pending`, `result`) with equatable equality
