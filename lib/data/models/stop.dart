class Stop {
  final String uuid;
  final String title;
  final String description;
  final double? lat;
  final double? lng;
  final String? imageUrl;
  final String? audioUrl;

  Stop({
    required this.uuid,
    required this.title,
    required this.description,
    this.lat,
    this.lng,
    this.imageUrl,
    this.audioUrl,
  });

  factory Stop.fromJson(Map<String, dynamic> json) {
    // Extract title
    String title = '';
    if (json['title'] is Map) {
      title = (json['title']['text'] ?? '') as String;
    } else if (json['title'] is String) {
      title = json['title'] as String;
    }

    // Extract description (could be in different fields)
    String description = '';
    if (json['text'] is Map) {
      description = (json['text']['text'] ?? '') as String;
    } else if (json['text'] is String) {
      description = json['text'] as String;
    } else if (json['summary'] is Map) {
      description = (json['summary']['text'] ?? '') as String;
    } else if (json['summary'] is String) {
      description = json['summary'] as String;
    }

    // Extract GPS
    double? lat;
    double? lng;
    try {
      final gps = json['gps'] as Map<String, dynamic>?;
      if (gps != null) {
        lat = (gps['latitude'] as num?)?.toDouble();
        lng = (gps['longitude'] as num?)?.toDouble();
      }
    } catch (_) {}

    // Extract media (first image and first audio)
    String? imageUrl;
    String? audioUrl;
    try {
      final media = json['media'] as List<dynamic>?;
      if (media != null && media.isNotEmpty) {
        for (final m in media) {
          final type = (m['type'] as String?) ?? '';
          final url = (m['url'] as String?) ?? (m['uri'] as String?);
          if (imageUrl == null && type.startsWith('image')) imageUrl = url;
          if (audioUrl == null && type.startsWith('audio')) audioUrl = url;
        }
      }
    } catch (_) {}

    return Stop(
      uuid: json['uuid'] as String,
      title: title.isNotEmpty ? title : 'Untitled',
      description: description,
      lat: lat,
      lng: lng,
      imageUrl: imageUrl,
      audioUrl: audioUrl,
    );
  }
}
