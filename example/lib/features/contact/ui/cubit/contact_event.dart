part of 'contact_cubit.dart';

@freezed
sealed class ContactEvent with _$ContactEvent {
  const factory nameChanged(String value) = _ContactNameChanged;

  const factory messageChanged(String value) = _ContactMessageChanged;

  const factory submitted() = _ContactSubmitted;
}
