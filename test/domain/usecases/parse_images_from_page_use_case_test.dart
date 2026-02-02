import 'package:book_toscrape_flutter/domain/entities/image_entity.dart';
import 'package:book_toscrape_flutter/domain/repositories/image_repository.dart';
import 'package:book_toscrape_flutter/domain/usecases/parse_images_from_page_use_case.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockImageRepository extends Mock implements ImageRepository {}

void main() {
  late ParseImagesFromPage useCase;
  late MockImageRepository mockImageRepository;

  setUp(() {
    mockImageRepository = MockImageRepository();
    useCase = ParseImagesFromPage(mockImageRepository);
  });

  const tUrl = 'https://example.com';
  const tImages = [
    ImageEntity(url: 'https://example.com/image1.jpg', alt: 'Image 1'),
    ImageEntity(url: 'https://example.com/image2.jpg', alt: 'Image 2'),
  ];

  test('should get list of images from the repository', () async {
    // arrange
    when(
      () => mockImageRepository.parseImagesFromPage(tUrl),
    ).thenAnswer((_) async => tImages);

    // act
    final result = await useCase(tUrl);

    // assert
    expect(result, tImages);
    verify(() => mockImageRepository.parseImagesFromPage(tUrl)).called(1);
    verifyNoMoreInteractions(mockImageRepository);
  });

  test('should propagate exception from repository', () async {
    // arrange
    final tException = Exception('Network Error');
    when(
      () => mockImageRepository.parseImagesFromPage(tUrl),
    ).thenAnswer((_) async => throw tException);

    // act
    final call = useCase(tUrl);

    // assert
    expect(call, throwsException);
    verify(() => mockImageRepository.parseImagesFromPage(tUrl)).called(1);
    verifyNoMoreInteractions(mockImageRepository);
  });
}
