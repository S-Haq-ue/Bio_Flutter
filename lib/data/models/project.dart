class Project {
  final String title;
  final String category;
  final String? role;
  final String? client;
  final String description;
  final String? detailedDescription;
  final String? imageUrl;
  final List<String> images;
  final List<String> tools;
  final List<String> highlights;
  final String? androidLink;
  final String? iosLink;
  final String? liveLink;
  final String? githubLink;

  const Project({
    required this.title,
    required this.category,
    this.role,
    this.client,
    required this.description,
    this.detailedDescription,
    this.imageUrl,
    this.images = const [],
    required this.tools,
    this.highlights = const [],
    this.androidLink,
    this.iosLink,
    this.liveLink,
    this.githubLink,
  });

  List<String> get galleryImages {
    if (images.isNotEmpty) return images;
    if (imageUrl != null) return [imageUrl!];
    return const [];
  }
}
