# inputz example

A Flutter app with four forms built on `inputz`, `flutter_bloc`, `freezed` and
`form_builder_validators`:

- **Contact**: a simple form with two text inputs
- **Delivery**: the fields of each delivery method live in their own variant of a sealed class,
  and a switch adds a tax ID input to the validation only while it's on
- **Pricing**: quantity, unit price and total price update each other
- **Survey builder**: questions and answers can be added and removed, and a group input checks
  that a question has at least two answers and that they differ

Run it:

```sh
flutter pub get
dart run build_runner build
flutter run
```
