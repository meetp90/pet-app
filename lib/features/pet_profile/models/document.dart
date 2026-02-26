class Document {
  final String id;
  final String name;
  final String type; // folder, image, pdf, doc
  final String url;

  Document({
    required this.id,
    required this.name,
    required this.type,
    required this.url,
  });

  factory Document.fromMap(Map<String, dynamic> map) {
    return Document(
      id: map['id'] as String? ?? '',
      name: map['name'] as String? ?? '',
      type: map['type'] as String? ?? '',
      url: map['url'] as String? ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'type': type,
      'url': url,
    };
  }
}
