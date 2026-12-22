part of 'delivery_cubit.dart';

@freezed
class const DeliveryState({
  required final DeliveryFormState details,
  final EmailInput email = const EmailInput(''),
  final bool invoice = false,
  final TaxIdInput taxId = const TaxIdInput(''),
  final Submission<Result<String>> submission = const .initial(),
}) with _$DeliveryState, InputzGroup {
  /// The tax ID is validated only while an invoice is wanted.
  @override
  List<Validatable> get inputs => [email, details, if (invoice) taxId];

  /// Shows errors on untouched fields of the visible inputs only.
  DeliveryState markAllAsDirty() => copyWith(
    email: email.toDirty(),
    details: details.markAllAsDirty(),
    taxId: invoice ? taxId.toDirty() : taxId,
  );
}
