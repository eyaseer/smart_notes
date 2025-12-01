import 'package:intl/intl.dart';

/// Helper utility functions
class HelperFunctions {
  /// Format date to readable format
  static String formatDate(DateTime date) {
    try {
      return DateFormat('MMM dd, yyyy').format(date);
    } catch (e) {
      return 'Invalid date';
    }
  }

  /// Format date with time
  static String formatDateWithTime(DateTime date) {
    try {
      return DateFormat('MMM dd, yyyy - hh:mm a').format(date);
    } catch (e) {
      return 'Invalid date';
    }
  }

  /// Get relative time (e.g., "2 hours ago")
  static String getRelativeTime(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inSeconds < 60) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes} min ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else {
      return formatDate(date);
    }
  }

  /// Truncate text to a specific length
  static String truncateText(String text, int maxLength) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength)}...';
  }

  /// Check if text is empty or null
  static bool isEmpty(String? text) {
    return text == null || text.trim().isEmpty;
  }

  /// Clean and validate text input
  static String cleanText(String? text) {
    if (text == null) return '';
    return text.trim();
  }

  /// Generate unique ID
  static String generateId() {
    return DateTime.now().millisecondsSinceEpoch.toString();
  }

  /// Validate email format
  static bool isValidEmail(String email) {
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return emailRegex.hasMatch(email);
  }

  /// Count words in text
  static int countWords(String text) {
    return text.trim().split(RegExp(r'\s+')).length;
  }

  /// Extract first line of text
  static String getFirstLine(String text) {
    final lines = text.split('\n');
    return lines.isNotEmpty ? lines.first : '';
  }

  /// Get preview text (first 100 characters)
  static String getPreview(String text, {int length = 100}) {
    if (text.length <= length) return text;
    return '${text.substring(0, length).replaceAll('\n', ' ')}...';
  }
}
