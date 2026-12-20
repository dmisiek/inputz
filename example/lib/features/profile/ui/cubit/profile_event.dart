part of 'profile_cubit.dart';

@freezed
sealed class ProfileEvent with _$ProfileEvent {
  const factory nameChanged(String value) = _ProfileNameChanged;

  const factory emailChanged(String value) = _ProfileEmailChanged;

  const factory notifyMeChanged({required bool enabled}) =
      _ProfileNotifyMeChanged;

  const factory submitted() = _ProfileSubmitted;
}
