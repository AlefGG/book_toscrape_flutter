import 'package:book_toscrape_flutter/domain/entities/image_entity.dart';
import 'package:book_toscrape_flutter/domain/repositories/image_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class ParseImagesFromPage {
  final ImageRepository _imageRepository;

  ParseImagesFromPage(this._imageRepository);

  Future<List<ImageEntity>> call(String pageUrl) {
    return _imageRepository.parseImagesFromPage(pageUrl);
  }
}
