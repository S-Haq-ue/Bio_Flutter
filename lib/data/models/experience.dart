/// Represents a work experience entry displayed in the experience timeline.
class Experience {
  final String role;
  final String company;
  final String location;
  final String duration;
  final List<String> highlights;
  final bool isCurrent;

  const Experience({
    required this.role,
    required this.company,
    required this.location,
    required this.duration,
    required this.highlights,
    this.isCurrent = false,
  });

  /// Returns the company name paired with its location when available.
  String get companyWithLocation =>
      location.isNotEmpty ? '$company, $location' : company;
}
