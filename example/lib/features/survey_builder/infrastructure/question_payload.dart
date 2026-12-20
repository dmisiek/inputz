import 'package:freezed_annotation/freezed_annotation.dart';

part 'question_payload.freezed.dart';

/// A question with its answers, as the backend gets it.
@freezed
abstract class QuestionPayload with _$QuestionPayload {
  const factory({required String text, required List<String> answers}) =
      _QuestionPayload;
}
