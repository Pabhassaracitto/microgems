// lib/core/constants/app_constants.dart

class AppConstants {
  // Doman timing — PRD v4.0 Section 4
  static const int defaultDisplayMs = 800;
  static const int minDisplayMs = 500;
  static const int maxDisplayMs = 2000;
  static const int audioMaxDelayMs = 50;       // AC-37
  static const int viewsToRetire = 30;          // AC-14
  static const int maxSessionCards = 30;        // AC-09
  static const int maxSessionMinutes = 5;
  static const int sessionsPerDay = 3;          // AC-11
  static const int maxActiveCategories = 10;   // AC-22
  static const int audioPreloadCount = 5;       // AC-37

  // Intelligence Program
  static const int maxIntelligenceLevel = 10;
  static const int minViewsForIPUnlock = 30;
  static const int maxProgramCardsPerSession = 5; // giữ buổi học ≤ 5 phút

  // Problem Solving
  static const int minViewsForProblemSolving = 5;
  static const int minViewsAbhidhamma = 15;     // AC D8
  static const int maxProblemSolvingQuestions = 5;
  static const int maxProblemSolvingAbhidhamma = 3; // AC D9

  // Fast learner mode
  static const int fastLearnerViews = 15;

  // Warning threshold — AC-21
  static const double retirementWarningThreshold = 0.7;

  // Chế độ Hành giả — D22 (nhớ lại chủ động + lặp lại ngắt quãng, SM-2)
  static const int newCardsPerDay = 10;
  static const int maxReviewsPerSession = 50;
  static const int masteryIntervalDays = 21; // thuần thục → mở level kế
  static const int maxIntervalDays = 365;

  // Legacy compatibility
  static const int defaultViewsToRetire = 30;
}
