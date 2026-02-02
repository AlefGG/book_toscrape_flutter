import 'package:book_toscrape_flutter/domain/entities/image_entity.dart';

abstract class ImageRepository {
  Future<List<ImageEntity>> parseImagesFromPage(String pageUrl);
}
