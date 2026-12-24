# inputz

[![style: very good analysis][very_good_analysis_badge]][very_good_analysis_link]
[![License: MIT][license_badge]][license_link]

Type-safe form inputs with validation for Dart and Flutter.

Each field of a form is a small class that holds its value, knows how to validate it, and remembers
whether the user has changed it:

```dart
final name = const NameInput('').updated('Anna');

name.value; // 'Anna'
name.isValid; // true
```

- Errors can be of any type: a `String`, an enum or a class of your own.
- Inputs combine into forms, and forms can be nested.
- No codegen required, but it plays nicely with it, e.g. [freezed](#freezed).

The idea comes from [formz](https://pub.dev/packages/formz).

Prefer reading code? See the [example app](example) with four complete forms.

## Installation

Once it's on [pub.dev](https://pub.dev/packages/inputz):

```sh
dart pub add inputz
```

Until then, pull it from git:

```yaml
dependencies:
  inputz:
    git: https://github.com/dmisiek/inputz.git
```

## Building a form

This section uses only inputz and builds a profile form step by step. Once you know the basics, see
[Using it with other packages](#using-it-with-other-packages): they make the work much easier, e.g.
freezed writes `copyWith` for you and form_builder_validators has the common validators ready.

> The snippets use primary constructors, which need Dart 3.13. On older versions, write regular
> constructors instead; inputz itself works from Dart 3.10.

### 1. Writing an input

Extend `Inputz<T, E>`, where `T` is the type of the value and `E` is the type of the error:

```dart
class const NameInput(super.value, {super.status})
    extends Inputz<String, String>
    implements Updatable<String> {
  @override
  NameInput updated(String value) => NameInput(value, status: .dirty);

  @override
  List<Validator<String, String>> get validators => [
    (value) => value.isEmpty ? 'Required' : null,
    (value) => value.length > 50 ? 'Use up to 50 characters' : null,
  ];
}
```

- `updated` returns a copy with a new value, marked as dirty. It comes from `Updatable`, which is
  optional but adds the helpers used below.
- `validators` are plain functions that return an error, or `null` when the value is fine. They run
  in order and the first error wins.

An error can be any type, e.g. an enum that you translate in the UI.

An input can also have fields of its own, and its validators can use them. Remember to pass them on
in `updated`:

```dart
class const BioInput(super.value, {super.status, final int maxLength = 200})
    extends Inputz<String, String>
    implements Updatable<String> {
  @override
  BioInput updated(String value) =>
      BioInput(value, status: .dirty, maxLength: maxLength);

  @override
  List<Validator<String, String>> get validators => [
    (value) =>
        value.length > maxLength ? 'Use up to $maxLength characters' : null,
  ];
}
```

### 2. Showing its error

A new input is _pure_. It becomes _dirty_ once its value is updated:

```dart
const name = NameInput('');
name.error; // 'Required'
name.displayError; // null, the input is still pure

final cleared = name.updated('');
cleared.displayError; // 'Required'
```

Use `displayError` in the UI, so that a fresh form isn't covered in errors:

```dart
TextField(
  onChanged: (value) => setState(() => name = name.updated(value)),
  decoration: InputDecoration(errorText: name.displayError),
)
```

To show the error of a field the user has skipped, e.g. on submit, call `name.toDirty()`.

### 3. Combining inputs into a form

Add `InputzGroup` to the class that holds your inputs and list the ones that count:

```dart
class const ProfileForm({
  final NameInput name = const NameInput(''),
  final EmailInput email = const EmailInput(''),
  final bool notifyMe = false,
}) with InputzGroup {
  @override
  List<Validatable> get inputs => [name, if (notifyMe) email];

  ProfileForm copyWith({NameInput? name, EmailInput? email, bool? notifyMe}) =>
      ProfileForm(
        name: name ?? this.name,
        email: email ?? this.email,
        notifyMe: notifyMe ?? this.notifyMe,
      );
}
```

The form now has `isValid`, `isNotValid`, `isPure` and `isDirty` too. Here the email counts only
while notifications are on.

```dart
var form = const ProfileForm();
form = form.copyWith(name: form.name.updated('Anna'));

form.isValid; // true
form.isDirty; // true
```

A form can contain other forms. List a nested one like any input, e.g. `[name, address]`, and its
inputs count as well.

### 4. Submitting the form

`Submission<T>` tracks what happens after the user presses the button. It is `initial`, `pending` or
`completed` with a result of type `T`. Keep it in your form next to the inputs, with
`const .initial()` as the default, and add it to `copyWith`:

```dart
enum SaveResult { saved, failed }

final Submission<SaveResult> submission;
```

Submitting then comes down to three steps:

```dart
Future<void> submit() async {
  if (form.submission.isPending) return;

  // 1. Not valid: show the errors of the fields that count.
  if (form.isNotValid) {
    form = form.copyWith(
      name: form.name.toDirty(),
      email: form.notifyMe ? form.email.toDirty() : form.email,
    );
    return;
  }

  // 2. Valid: start saving.
  form = form.copyWith(submission: const .pending());

  // 3. Keep the result, also when saving throws.
  try {
    final result = await save(form);
    form = form.copyWith(submission: .completed(result));
  } on Exception {
    form = form.copyWith(submission: const .completed(.failed));
  }
}
```

In the UI, use `isPending` to disable the button, `result` to react to the outcome, or a `switch` to
cover every state:

```dart
final label = switch (form.submission) {
  SubmissionInitial() => 'Save',
  SubmissionPending() => 'Saving...',
  SubmissionCompleted(result: .saved) => 'Saved',
  SubmissionCompleted(result: .failed) => 'Try again',
};
```

### 5. Working with lists

When the user can add and remove fields, make the list an input whose value is a list of inputs. Its
validators check the list as a whole, and `InputzGroup` makes every item count too:

```dart
class const AnswersInput(super.value, {super.status})
    extends Inputz<List<AnswerInput>, String>
    with InputzGroup
    implements Updatable<List<AnswerInput>> {
  @override
  List<Validatable> get inputs => value;

  @override
  AnswersInput updated(List<AnswerInput> value) =>
      AnswersInput(value, status: .dirty);

  @override
  List<Validator<List<AnswerInput>, String>> get validators => [
    (answers) => answers.length < 2 ? 'Add at least two answers' : null,
  ];
}
```

`Updatable` lists come with helpers that change the items and mark the list as dirty:

```dart
answers = answers.withAdded(const AnswerInput(''));
answers = answers.withUpdatedAt(0, (answer) => answer.updated('Yes'));
answers = answers.withRemovedAt(1);
answers = answers.withAllUpdated(
  (answer) => answer.updated(answer.value.trim()),
);
```

`answers.displayError` is only about the list itself, so show it under the list. Each item still has
its own `displayError`, while `answers.isValid` covers both.

On submit, mark every item to show the errors of the list and of all its items:

```dart
answers = answers.withAllUpdated((answer) => answer.toDirty());
```

`answers.toDirty()` alone marks only the list. When the items are forms, give the form its own
`toDirty` that marks its inputs, and use it the same way.

### 6. Sharing a base input

Once you have a few inputs, move the common part to a base class:

```dart
abstract class const Input<T>(super.value, {super.status})
    extends Inputz<T, String>
    implements Updatable<T>;
```

Your inputs can then simply extend `Input<String>`. The error type is chosen in one place, and every
input has to provide `updated`.

### 7. Organizing inputs and validators

inputz doesn't decide where your code lives. As the app grows, two choices are worth making early.

**Shared inputs or new ones for each screen.** A field that means the same everywhere, such as an
email, can be a single `EmailInput` for the whole app, so its rules are written once. You can also
give every screen its own inputs, which keeps screens independent: changing a rule in one doesn't
affect the others. It's up to your project, and you can mix both. The example app does: it shares
[`EmailInput`](example/lib/common/models/email_input.dart) between two forms and keeps
[the delivery inputs](example/lib/features/delivery/ui/models/delivery_inputs.dart) next to their
screen.

**One class for validators.** Whichever you choose, the same rules come back in many inputs. Gather
them in one class:

```dart
abstract final class Validators {
  static Validator<String, String> required() =>
      (value) => value.isEmpty ? 'Required' : null;

  static Validator<String, String> maxLength(int max) =>
      (value) => value.length > max ? 'Use up to $max characters' : null;
}
```

An input then only lists the rules it needs, and the messages stay the same across the app:

```dart
class const NameInput(super.value, {super.status}) extends Input<String> {
  @override
  NameInput updated(String value) => NameInput(value, status: .dirty);

  @override
  List<Validator<String, String>> get validators => [
    Validators.required(),
    Validators.maxLength(50),
  ];
}
```

See [`Validators`](example/lib/common/validators/validators.dart) in the example app, where rules
for lists have translated messages.

## Using it with other packages

inputz has no opinion on the rest of your stack: inputs are immutable classes and validators are
plain functions. These packages fit especially well.

### freezed

`Inputz` doesn't define `==`, because only your class knows all of its fields. State management
libraries such as bloc compare states to skip needless rebuilds, so it's worth adding.
[freezed](https://pub.dev/packages/freezed) generates it together with `copyWith`, for inputs and
forms alike. It is the setup we recommend.

An input is a [classic class](https://pub.dev/packages/freezed#classic-classes), here extending the
`Input` from [step 6](#6-sharing-a-base-input):

```dart
@freezed
class const NameInput(super.value, {super.status})
    extends Input<String>
    with _$NameInput {
  @override
  NameInput updated(String value) => copyWith(value: value, status: .dirty);

  @override
  List<Validator<String, String>> get validators => [
    (value) => value.isEmpty ? 'Required' : null,
    (value) => value.length > 50 ? 'Use up to 50 characters' : null,
  ];
}
```

With `copyWith`, `updated` keeps any extra fields of the input on its own.

A form looks like the one from [step 3](#3-combining-inputs-into-a-form), minus the handwritten
`copyWith`:

```dart
@freezed
class const ProfileForm({
  final NameInput name = const NameInput(''),
  final EmailInput email = const EmailInput(''),
  final bool notifyMe = false,
  final Submission<SaveResult> submission = const .initial(),
}) with _$ProfileForm, InputzGroup {
  @override
  List<Validatable> get inputs => [name, if (notifyMe) email];
}
```

For a form with variants, use a sealed class with `const factory` constructors, like
[`DeliveryFormState`](example/lib/features/delivery/ui/models/delivery_form_state.dart) in the example
app.

### form_builder_validators

[form_builder_validators](https://pub.dev/packages/form_builder_validators) is a large set of
ready-made validators. When your error type is `String`, put them straight on the list, next to your
own:

```dart
@override
List<Validator<String, String>> get validators => [
  FormBuilderValidators.required(),
  FormBuilderValidators.maxLength(50),
  (value) => value.contains('@') ? 'Enter a name, not an email' : null,
];
```

Their messages are already translated. Add `FormBuilderLocalizations.delegate` to the
`localizationsDelegates` of your app to follow its language; without it they are in English.

### bloc

A form is an ordinary immutable state, so a cubit only has to replace the input that changed.
`submit` is the same as in [step 4](#4-submitting-the-form):

```dart
class ProfileCubit(final ProfileRepository _repository)
    extends Cubit<ProfileForm> {
  this : super(const ProfileForm());

  void nameChanged(String value) =>
      emit(state.copyWith(name: state.name.updated(value)));

  void emailChanged(String value) =>
      emit(state.copyWith(email: state.email.updated(value)));

  void notifyMeChanged({required bool enabled}) =>
      emit(state.copyWith(notifyMe: enabled));

  Future<void> submit() async {
    if (state.submission.isPending) return;

    if (state.isNotValid) {
      emit(
        state.copyWith(
          name: state.name.toDirty(),
          email: state.notifyMe ? state.email.toDirty() : state.email,
        ),
      );
      return;
    }

    emit(state.copyWith(submission: const .pending()));

    try {
      final result = await _repository.save(state);
      if (isClosed) return;
      
      emit(state.copyWith(submission: .completed(result)));
    } on Exception {
      if (isClosed) return;
      emit(state.copyWith(submission: const .completed(.failed)));
    }
  }
}
```

Any other state management works the same way.

### equatable

If you'd rather not generate code, [equatable](https://pub.dev/packages/equatable) covers equality.
List `value`, `status` and any extra fields in `props`:

```dart
class const NameInput(super.value, {super.status})
    extends Input<String>
    with Equatable {
  // updated and validators stay the same as in step 1

  @override
  List<Object?> get props => [value, status];
}
```

## Example app

The [example](example) app puts it all together with flutter_bloc, freezed and
form_builder_validators:

- [Profile](example/lib/features/profile): a basic form with an email that counts only while
  notifications are on
- [Delivery](example/lib/features/delivery): the selected delivery method decides which fields are
  shown, using nested forms
- [Pricing](example/lib/features/pricing): quantity, unit price and total price recalculate one
  another
- [Survey builder](example/lib/features/survey_builder): questions and answers added and removed by
  the user, with rules for whole lists

[license_badge]: https://img.shields.io/badge/license-MIT-blue.svg

[license_link]: https://opensource.org/licenses/MIT

[very_good_analysis_badge]: https://img.shields.io/badge/style-very_good_analysis-B22C89.svg

[very_good_analysis_link]: https://pub.dev/packages/very_good_analysis
