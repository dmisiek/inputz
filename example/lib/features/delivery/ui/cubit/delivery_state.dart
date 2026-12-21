part of 'delivery_cubit.dart';

@freezed
abstract class DeliveryState with _$DeliveryState, InputzMixin {
  const factory({
    @Default(EmailInput('')) EmailInput email,
    @Default(DeliveryFormState.courier()) DeliveryFormState details,
    @Default(false) bool invoice,
    @Default(TaxIdInput('')) TaxIdInput taxId,
    @Default(Submit<Result<String>>.initial()) Submit<Result<String>> submit,
  }) = _DeliveryState;

  const new _();

  /// The tax ID is validated only while an invoice is wanted.
  @override
  List<Inputz<dynamic, dynamic>> get inputs => [
    email,
    ...details.inputs,
    if (invoice) taxId,
  ];

  /// Shows errors on untouched fields of the visible inputs only.
  DeliveryState markAllAsDirty() => copyWith(
    email: email.toDirty(),
    details: details.markAllAsDirty(),
    taxId: invoice ? taxId.toDirty() : taxId,
  );
}
