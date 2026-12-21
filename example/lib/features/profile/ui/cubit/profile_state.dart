part of 'profile_cubit.dart';

@freezed
abstract class ProfileState with _$ProfileState, InputzMixin {
  const factory({
    @Default(NameInput('')) NameInput name,
    @Default(EmailInput('')) EmailInput email,
    @Default(false) bool notifyMe,
    @Default(Submit<Result<String>>.initial()) Submit<Result<String>> submit,
  }) = _ProfileState;

  const new _();

  // email is validated only when the user wants notifications
  @override
  List<Inputz<dynamic, dynamic>> get inputs => [name, if (notifyMe) email];

  /// Shows errors on untouched fields of the visible inputs only.
  ProfileState markAllAsDirty() =>
      copyWith(name: name.toDirty(), email: notifyMe ? email.toDirty() : email);
}
