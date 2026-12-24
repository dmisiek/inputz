# Changelog

## 0.1.0

Initial release.

### Single inputs

- `Inputz<T, E>`: base class for a form input with a single constructor, a `value`, an
  `InputStatus` (`pure`/`dirty`) and a list of `validators`
- `Validator<T, E>`: a plain function, compatible with form_builder_validators
- `error`, `displayError` (the `error` once `status` is dirty), `isValid`, `isNotValid`, `isPure`,
  `isDirty`
- `Updatable<T>`: optional interface for a single `updated(value)` that marks the input as dirty
- `toDirty()` extension for `Updatable` inputs, which on a list input covers its `Updatable` items
  too

### Forms and lists

- `InputzGroup`: validity and dirtiness of the selected `inputs` of a form state together, at any
  level of nesting; mixed into a list input, it makes the items count next to the list's own
  validators
- `Validatable`: an object that can be validated, e.g. an input or an input group
- `withAdded`, `withRemovedAt`, `withUpdatedAt` and `withAllUpdated` extensions for `Updatable` list
  inputs, which mark the list as dirty
- `Submission<T>`: submission state (`initial`, `pending`, `completed`), compared by value
