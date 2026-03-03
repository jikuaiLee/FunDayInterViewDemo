class AudioEntity {
  final int id;
  final String title;
  final String? summary;
  final String url;
  final String? fileExt;
  final String modified;

  AudioEntity({
    required this.id,
    required this.title,
    this.summary,
    required this.url,
    this.fileExt,
    required this.modified,
  });

  factory AudioEntity.fromJson(Map<String, dynamic> json) {
    return AudioEntity(
      id: json['id'],
      title: json['title'],
      summary: json['summary'],
      url: json['url'],
      fileExt: json['file_ext'],
      modified: json['modified'],
    );
  }
}
