part of 'profile_cubit.dart';

@freezed
class const ProfileState({
  final NameInput name = const NameInput(''),
  final EmailInput email = const EmailInput(''),
  final bool notifyMe = false,
  final Submission<Result<String>> submission = const .initial(),
}) with _$ProfileState, InputzGroup {
  /// The email is validated only while notifications are on.
  @override
  List<Validatable> get inputs => [name, if (notifyMe) email];

  /// Shows errors on untouched fields of the visible inputs only.
  ProfileState markAllAsDirty() =>
      copyWith(name: name.toDirty(), email: notifyMe ? email.toDirty() : email);
}
