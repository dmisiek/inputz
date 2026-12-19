part of 'contact_cubit.dart';

@freezed
abstract class ContactState with _$ContactState, InputzMixin {
  const factory({
    @Default(NameInput('')) NameInput name,
    @Default(MessageInput('')) MessageInput message,
    @Default(Submit<String>.initial()) Submit<String> submit,
  }) = _ContactState;

  const new _();

  @override
  List<Inputz<dynamic, dynamic>> get inputs => [name, message];

  /// Shows errors on untouched fields too.
  ContactState markAllAsDirty() =>
      copyWith(name: name.toDirty(), message: message.toDirty());
}
