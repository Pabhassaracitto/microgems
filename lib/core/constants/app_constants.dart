// lib/core/constants/app_constants.dart

class AppConstants {
  // Doman constants — PRD v4.0 Section 4
  static const int defaultDisplayMs = 800;
  static const int minDisplayMs = 500;
  static const int maxDisplayMs = 2000;
  static const int audioMaxDelayMs = 50;      // AC-37
  static const int defaultViewsToRetire = 30; // AC-14
  static const int maxSessionCards = 30;
  static const int maxSessionMinutes = 5;
  static const int sessionsPerDay = 3;
  static const int maxActiveCategories = 10;  // AC-22

  // MicroGems specific
  static const int minViewsForProblemSolving = 5;     // Kinh Tạng
  static const int minViewsAbhidhamma = 15;            // AC D8
  static const int maxProblemSolvingQuestions = 3;     // Luận Tạng
}

class ColorConstants {
  static const int akusala = 0xFFD1D5DB;  // Neutral Gray (for ▲)
  static const int sobhana = 0xFF9CA3AF;  // Neutral Blue-Gray (for ●)
  static const int abyakata = 0xFFE5E7EB; // Neutral Beige (for ■)
}
