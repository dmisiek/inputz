# inputz example

A Flutter app with four forms built on `inputz`, `flutter_bloc`, `freezed` and
`form_builder_validators`, from a basic form to a dynamic one:

- **Profile** (basic form): text inputs with validation, form-level validity and submission state;
  the email is validated only while notifications are on
- **Delivery** (dependent fields): the selected delivery method decides which fields are shown and
  validated
- **Pricing** (values set from code): quantity, unit price and total price recalculate one another
- **Survey builder** (dynamic form): questions and answers are added and removed by the user, and
  group inputs enforce rules across a list, using custom validators with translated messages

Run it:

```sh
flutter pub get
dart run build_runner build
flutter run
```
