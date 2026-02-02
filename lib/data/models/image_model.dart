import 'package:book_toscrape_flutter/domain/entities/image_entity.dart';

class ImageModel extends ImageEntity {
  const ImageModel({required super.url, super.alt});

  factory ImageModel.fromJson(Map<String, dynamic> json) {
    return ImageModel(url: json['url'] as String, alt: json['alt'] as String?);
  }
}
