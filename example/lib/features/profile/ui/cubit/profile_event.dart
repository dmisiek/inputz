part of 'profile_cubit.dart';

@freezed
sealed class ProfileEvent with _$ProfileEvent {
  const factory nameChanged(String value) = _NameChanged;

  const factory emailChanged(String value) = _EmailChanged;

  const factory notifyMeChanged({required bool enabled}) = _NotifyMeChanged;

  const factory submitted() = _Submitted;
}
