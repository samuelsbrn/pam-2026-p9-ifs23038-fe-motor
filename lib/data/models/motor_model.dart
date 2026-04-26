class Motor {
  final int id;
  final String title;
  final String type;
  final String description;
  final String popularityReason;
  final String createdAt;

  Motor({
    required this.id,
    required this.title,
    required this.type,
    required this.description,
    required this.popularityReason,
    required this.createdAt,
  });

  factory Motor.fromJson(Map<String, dynamic> json) {
    return Motor(
      id: json['id'],
      title: json['title'],
      type: json['type'] ?? json['genre'] ?? '-',
      description: json['description'],
      popularityReason: json['popularity_reason'] ?? '-',
      createdAt: json['created_at'],
    );
  }
}
