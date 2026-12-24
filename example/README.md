# inputz example

A Flutter app with four complete forms, which puts [inputz](../README.md) together with
flutter_bloc, freezed and form_builder_validators:

- [Profile](lib/features/profile): a basic form with an email that counts only while notifications
  are on
- [Delivery](lib/features/delivery): the selected delivery method decides which fields are shown,
  using nested forms
- [Pricing](lib/features/pricing): quantity, unit price and total price recalculate one another
- [Survey builder](lib/features/survey_builder): questions and answers added and removed by the
  user, with rules for whole lists

Run it:

```sh
flutter pub get
dart run build_runner build
flutter run
```
