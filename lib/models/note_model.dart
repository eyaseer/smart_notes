/// Note model for AI Smart Notes app
class Note {
  final String id;
  final String title;
  final String content;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isPinned;
  final List<String> attachments;
  final String? color;
  final List<String> tags;

  Note({
    required this.id,
    required this.title,
    required this.content,
    required this.createdAt,
    required this.updatedAt,
    required this.isPinned,
    required this.attachments,
    this.color,
    List<String>? tags,
  }) : tags = tags ?? [];

  /// Create a copy of this note with modified fields
  Note copyWith({
    String? id,
    String? title,
    String? content,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isPinned,
    List<String>? attachments,
    String? color,
    List<String>? tags,
  }) {
    return Note(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isPinned: isPinned ?? this.isPinned,
      attachments: attachments ?? this.attachments,
      color: color ?? this.color,
      tags: tags ?? this.tags,
    );
  }

  /// Convert Note to Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'isPinned': isPinned,
      'attachments': attachments,
      'color': color,
      'tags': tags,
    };
  }

  /// Create Note from Map
  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'] as String,
      title: map['title'] as String,
      content: map['content'] as String,
      createdAt: DateTime.parse(map['createdAt'] as String),
      updatedAt: DateTime.parse(map['updatedAt'] as String),
      isPinned: map['isPinned'] as bool? ?? false,
      attachments: List<String>.from(map['attachments'] as List? ?? []),
      color: map['color'] as String?,
      tags: List<String>.from(map['tags'] as List? ?? []),
    );
  }

  @override
  String toString() => 'Note(id: $id, title: $title, isPinned: $isPinned)';
}
