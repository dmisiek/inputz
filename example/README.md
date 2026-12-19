# inputz example

A Flutter app with two forms built on `inputz`, `flutter_bloc` and `freezed`:

- **Contact**: a simple form with two text inputs
- **Delivery**: the fields depend on the selected delivery method (a plain enum, not an input),
  while the email input is always there

Run it:

```sh
flutter pub get
dart run build_runner build
flutter run
```
