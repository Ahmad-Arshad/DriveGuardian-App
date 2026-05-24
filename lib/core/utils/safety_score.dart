import '../models/violation.dart';

class SafetyScoreUtils {
  static double calculateScore(List<Violation> violations) {
    double score = 100;

    for (final violation in violations) {
      switch (violation.type) {
        case ViolationType.sleeping:
          score -= 20;
          break;
        case ViolationType.texting:
          score -= 15;
          break;
        case ViolationType.calling:
          score -= 12;
          break;
        case ViolationType.smoking:
          score -= 10;
          break;
        case ViolationType.eating:
          score -= 8;
          break;
        case ViolationType.lookingBack:
          score -= 10;
          break;
      }
    }

    if (violations.length >= 5) {
      score -= 5;
    }

    if (violations.length >= 8) {
      score -= 5;
    }

    if (score < 0) {
      score = 0;
    }

    return score;
  }

  static String getLevel(double score) {
    if (score >= 90) {
      return 'Safe';
    } else if (score >= 75) {
      return 'Moderate';
    } else if (score >= 50) {
      return 'Risky';
    } else {
      return 'Dangerous';
    }
  }

  static String getShortRemark(double score) {
    if (score >= 90) {
      return 'Excellent driving behavior';
    } else if (score >= 75) {
      return 'Minor risky behavior observed';
    } else if (score >= 50) {
      return 'Frequent distractions detected';
    } else {
      return 'High risk driving pattern';
    }
  }
}