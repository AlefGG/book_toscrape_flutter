part of 'image_parser_bloc.dart';

abstract class ImageParserEvent extends Equatable {
  const ImageParserEvent();

  @override
  List<Object> get props => [];
}

class LoadImagesEvent extends ImageParserEvent {
  final String url;

  const LoadImagesEvent(this.url);

  @override
  List<Object> get props => [url];
}
