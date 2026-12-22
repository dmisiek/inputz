part of 'profile_cubit.dart';

@freezed
abstract class ProfileState with _$ProfileState, InputzGroup {
  const factory({
    @Default(NameInput('')) NameInput name,
    @Default(EmailInput('')) EmailInput email,
    @Default(false) bool notifyMe,
    @Default(Submission<Result<String>>.initial())
    Submission<Result<String>> submission,
  }) = _ProfileState;

  const new _();

  // email is validated only when the user wants notifications
  @override
  List<Validatable> get inputs => [name, if (notifyMe) email];

  /// Shows errors on untouched fields of the visible inputs only.
  ProfileState markAllAsDirty() =>
      copyWith(name: name.toDirty(), email: notifyMe ? email.toDirty() : email);
}
