import 'package:equatable/equatable.dart';

class ImageEntity extends Equatable {
  final String url;
  final String? alt;

  const ImageEntity({required this.url, this.alt});

  @override
  List<Object?> get props => [url, alt];
}
