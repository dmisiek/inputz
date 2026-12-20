# inputz example

A Flutter app with three forms built on `inputz`, `flutter_bloc` and `freezed`:

- **Contact**: a simple form with two text inputs
- **Delivery**: the fields of each delivery method live in their own variant of a sealed class,
  and a switch adds a tax ID input to the validation only while it's on
- **Pricing**: quantity, unit price and total price update each other

Run it:

```sh
flutter pub get
dart run build_runner build
flutter run
```
