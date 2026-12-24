# Changelog

## 0.1.0

Initial release.

- `Inputz<T, E>`: base class for a form input with a single constructor, a `value`, an
  `InputStatus` (`pure`/`dirty`) and a list of `validators`
- `error`, `displayError` (the `error` once `status` is dirty), `isValid`, `isNotValid`, `isPure`,
  `isDirty`
- `Validator<T, E>`: a plain function, compatible with form_builder_validators
- `Updatable<T>`: optional interface for a single `updated(value)` that marks the input as dirty
- `toDirty()` extension for `Updatable` inputs, which on a list input covers its items too
- `withAdded`, `withRemovedAt`, `withUpdatedAt` and `withAllUpdated` extensions for `Updatable` list
  inputs, which mark the list as dirty
- `InputzGroup`: validity and dirtiness of the selected `inputs` together, for a form state at
  any level of nesting; mixed into an `Inputz`, its own validators count too, e.g. a list input
  whose items should count
- `Validatable`: an object that can be validated, e.g. an input or an input group
- `Submission<T>`: submission state (`initial`, `pending`, `completed`), compared by value
