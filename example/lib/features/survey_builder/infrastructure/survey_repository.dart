import 'package:inputz_example/features/survey_builder/infrastructure/question_payload.dart';

/// Fake backend: saving always succeeds after a short delay.
class SurveyRepository {
  Future<void> save({
    required String title,
    required List<QuestionPayload> questions,
  }) async {
    await Future<void>.delayed(const Duration(seconds: 1));
  }
}
