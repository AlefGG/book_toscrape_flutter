import 'package:bloc/bloc.dart';
import 'package:book_toscrape_flutter/domain/entities/image_entity.dart';
import 'package:book_toscrape_flutter/domain/usecases/parse_images_from_page_use_case.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

part 'image_parser_event.dart';
part 'image_parser_state.dart';

@injectable
class ImageParserBloc extends Bloc<ImageParserEvent, ImageParserState> {
  final ParseImagesFromPage _parseImagesFromPage;

  ImageParserBloc(this._parseImagesFromPage) : super(ImageParserInitial()) {
    on<LoadImagesEvent>(_onLoadImages);
  }

  Future<void> _onLoadImages(
    LoadImagesEvent event,
    Emitter<ImageParserState> emit,
  ) async {
    emit(ImageParserLoading());
    try {
      if (event.url.trim().isEmpty) {
        emit(const ImageParserError("Ссылка не может быть пустой"));
        return;
      }

      final uri = Uri.tryParse(event.url);
      if (uri == null || !uri.hasScheme) {
        emit(const ImageParserError("Некорректная ссылка"));
        return;
      }

      final images = await _parseImagesFromPage(event.url);

      if (images.isEmpty) {
        emit(const ImageParserError("Изображения не найдены"));
      } else {
        emit(ImageParserLoaded(images));
      }
    } catch (e) {
      emit(ImageParserError(e.toString()));
    }
  }
}
