import 'package:dio/dio.dart';
import 'package:html/parser.dart' as html_parser;
import 'package:injectable/injectable.dart';
import 'package:book_toscrape_flutter/data/models/image_model.dart';

abstract class ImageRemoteDataSource {
  Future<List<ImageModel>> fetchImages(String url);
}

@LazySingleton(as: ImageRemoteDataSource)
class ImageRemoteDataSourceImpl implements ImageRemoteDataSource {
  final Dio _dio;

  ImageRemoteDataSourceImpl(this._dio);

  @override
  Future<List<ImageModel>> fetchImages(String url) async {
    try {
      final response = await _dio.get(url);

      if (response.statusCode == 200) {
        final document = html_parser.parse(response.data);
        final images = <ImageModel>[];
        final seenUrls = <String>{};

        final imgTags = document.getElementsByTagName('img');

        final uri = Uri.parse(url);

        for (final img in imgTags) {
          final src = img.attributes['src'];
          final alt = img.attributes['alt'];

          if (src != null && src.isNotEmpty) {
            final resolvedUrl = uri.resolve(src).toString();

            if (!seenUrls.contains(resolvedUrl)) {
              seenUrls.add(resolvedUrl);
              images.add(ImageModel(url: resolvedUrl, alt: alt));
            }
          }
        }
        return images;
      } else {
        throw Exception('Failed to load page: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to fetch images: $e');
    }
  }
}
