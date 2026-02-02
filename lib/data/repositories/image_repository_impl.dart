import 'package:book_toscrape_flutter/data/datasources/image_remote_data_source.dart';
import 'package:book_toscrape_flutter/domain/entities/image_entity.dart';
import 'package:book_toscrape_flutter/domain/repositories/image_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: ImageRepository)
class ImageRepositoryImpl implements ImageRepository {
  final ImageRemoteDataSource _dataSource;

  ImageRepositoryImpl(this._dataSource);

  @override
  Future<List<ImageEntity>> parseImagesFromPage(String pageUrl) async {
    return await _dataSource.fetchImages(pageUrl);
  }
}
