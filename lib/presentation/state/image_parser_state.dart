part of 'image_parser_bloc.dart';

abstract class ImageParserState extends Equatable {
  const ImageParserState();

  @override
  List<Object> get props => [];
}

class ImageParserInitial extends ImageParserState {}

class ImageParserLoading extends ImageParserState {}

class ImageParserLoaded extends ImageParserState {
  final List<ImageEntity> images;

  const ImageParserLoaded(this.images);

  @override
  List<Object> get props => [images];
}

class ImageParserError extends ImageParserState {
  final String message;

  const ImageParserError(this.message);

  @override
  List<Object> get props => [message];
}
