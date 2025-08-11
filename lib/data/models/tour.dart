import 'package:mumbai_heritage_walk/core/constants/app_strings.dart';

class Tour {
  final String uuid;
  final String status;
  final String title;
  final String type;
  final List<String> languages;
  final MapBounds? map;
  final String hash;
  final int size;
  final ContentProvider? contentProvider;
  final Reviews? reviews;
  final Publisher? publisher;
  final Contacts? contacts;
  final List<TourContent> content;

  Tour({
    required this.uuid,
    required this.status,
    required this.title,
    required this.type,
    required this.languages,
    this.map,
    required this.hash,
    required this.size,
    this.contentProvider,
    this.reviews,
    this.publisher,
    this.contacts,
    required this.content,
  });

  String get titleText => content.firstOrNull?.title ?? '';
  String get description => content.firstOrNull?.desc ?? '';
  double get reviewRating => reviews?.ratingAverage ?? 0;
  String get address {
    final address = contacts?.address ?? AppStrings.noAddress;
    final city = contacts?.city ?? '';
    return city.isNotEmpty ? city : address;
  }

  factory Tour.fromJson(Map<String, dynamic> json) {
    return Tour(
      uuid: json['uuid'] ?? '',
      status: json['status'] ?? '',
      title: json['title'] ?? '',
      type: json['type'] ?? '',
      languages: (json['languages'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      map: json['map'] != null ? MapBounds.fromJson(json['map']) : null,
      hash: json['hash'] ?? '',
      size: json['size'] ?? 0,
      contentProvider: json['content_provider'] != null
          ? ContentProvider.fromJson(json['content_provider'])
          : null,
      reviews:
          json['reviews'] != null ? Reviews.fromJson(json['reviews']) : null,
      publisher: json['publisher'] != null
          ? Publisher.fromJson(json['publisher'])
          : null,
      contacts:
          json['contacts'] != null ? Contacts.fromJson(json['contacts']) : null,
      content: (json['content'] as List<dynamic>?)
              ?.map((e) => TourContent.fromJson(e))
              .toList() ??
          [],
    );
  }
}

class MapBounds {
  final String bounds;
  MapBounds({required this.bounds});

  factory MapBounds.fromJson(Map<String, dynamic> json) {
    return MapBounds(bounds: json['bounds'] ?? '');
  }
}

class ContentProvider {
  final String uuid;
  final String name;
  final String copyright;

  ContentProvider({
    required this.uuid,
    required this.name,
    required this.copyright,
  });

  factory ContentProvider.fromJson(Map<String, dynamic> json) {
    return ContentProvider(
      uuid: json['uuid'] ?? '',
      name: json['name'] ?? '',
      copyright: json['copyright'] ?? '',
    );
  }
}

class Reviews {
  final double ratingAverage;
  final int ratingsCount;
  final int reviewsCount;

  Reviews({
    required this.ratingAverage,
    required this.ratingsCount,
    required this.reviewsCount,
  });

  factory Reviews.fromJson(Map<String, dynamic> json) {
    return Reviews(
      ratingAverage: (json['rating_average'] ?? 0).toDouble(),
      ratingsCount: json['ratings_count'] ?? 0,
      reviewsCount: json['reviews_count'] ?? 0,
    );
  }
}

class Publisher {
  final String uuid;
  final String type;
  final List<String> languages;
  final String status;
  final String hash;
  final String title;
  final String summary;
  final String language;
  final ContentProvider? contentProvider;

  Publisher({
    required this.uuid,
    required this.type,
    required this.languages,
    required this.status,
    required this.hash,
    required this.title,
    required this.summary,
    required this.language,
    this.contentProvider,
  });

  factory Publisher.fromJson(Map<String, dynamic> json) {
    return Publisher(
      uuid: json['uuid'] ?? '',
      type: json['type'] ?? '',
      languages: (json['languages'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      status: json['status'] ?? '',
      hash: json['hash'] ?? '',
      title: json['title'] ?? '',
      summary: json['summary'] ?? '',
      language: json['language'] ?? '',
      contentProvider: json['content_provider'] != null
          ? ContentProvider.fromJson(json['content_provider'])
          : null,
    );
  }
}

class Contacts {
  final String country;
  final String city;
  final String address;

  Contacts({
    required this.country,
    required this.city,
    required this.address,
  });

  factory Contacts.fromJson(Map<String, dynamic> json) {
    return Contacts(
      country: json['country'] ?? '',
      city: json['city'] ?? '',
      address: json['address'] ?? '',
    );
  }
}

class TourContent {
  final List<AudioContent> audio;
  final List<ImageContent> images;
  final String title;
  final String desc;

  TourContent({
    required this.audio,
    required this.images,
    required this.title,
    required this.desc,
  });

  factory TourContent.fromJson(Map<String, dynamic> json) {
    return TourContent(
      audio: (json['audio'] as List<dynamic>?)
              ?.map((e) => AudioContent.fromJson(e))
              .toList() ??
          [],
      images: (json['images'] as List<dynamic>?)
              ?.map((e) => ImageContent.fromJson(e))
              .toList() ??
          [],
      title: json['title'] as String? ?? '',
      desc: json['desc'] as String? ?? '',
    );
  }
}

class AudioContent {
  final String uuid;
  final String type;
  final int duration;
  final int order;
  final String hash;
  final int size;

  AudioContent({
    required this.uuid,
    required this.type,
    required this.duration,
    required this.order,
    required this.hash,
    required this.size,
  });

  factory AudioContent.fromJson(Map<String, dynamic> json) {
    return AudioContent(
      uuid: json['uuid'] ?? '',
      type: json['type'] ?? '',
      duration: json['duration'] ?? 0,
      order: json['order'] ?? 0,
      hash: json['hash'] ?? '',
      size: json['size'] ?? 0,
    );
  }
}

class ImageContent {
  final String uuid;

  ImageContent({required this.uuid});

  factory ImageContent.fromJson(Map<String, dynamic> json) {
    return ImageContent(
      uuid: json['uuid'] ?? '',
    );
  }
}
