String? requiredText(String? value, {String label = 'This field'}) =>
    value == null || value.trim().isEmpty ? '$label is required.' : null;

String? validCourseCode(String? value) {
  final trimmed = value?.trim() ?? '';
  if (trimmed.isEmpty) return 'Course code is required.';
  if (!RegExp(r'^[A-Za-z0-9_-]{2,20}$').hasMatch(trimmed)) {
    return 'Use 2–20 letters or numbers for the course code.';
  }
  return null;
}

String normalizeCourseCode(String value) => value.trim().toUpperCase();
