import 'package:book_toscrape_flutter/di.dart';
import 'package:book_toscrape_flutter/domain/entities/image_entity.dart';
import 'package:book_toscrape_flutter/presentation/state/image_parser_bloc.dart';
import 'package:book_toscrape_flutter/presentation/widgets/custom_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ImageParserPage extends StatelessWidget {
  const ImageParserPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<ImageParserBloc>(),
      child: const ImageParserView(),
    );
  }
}

class ImageParserView extends StatefulWidget {
  const ImageParserView({super.key});

  @override
  State<ImageParserView> createState() => _ImageParserViewState();
}

class _ImageParserViewState extends State<ImageParserView> {
  final TextEditingController _urlController = TextEditingController(
    text: 'https://books.toscrape.com/',
  );

  @override
  void dispose() {
    _urlController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Image Parser')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _urlController,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () {
                    context.read<ImageParserBloc>().add(
                      LoadImagesEvent(_urlController.text),
                    );
                    FocusManager.instance.primaryFocus?.unfocus();
                  },
                  child: const Text('Загрузить'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: BlocBuilder<ImageParserBloc, ImageParserState>(
                builder: (context, state) {
                  if (state is ImageParserLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is ImageParserLoaded) {
                    var images = state.images;
                    return _LoadedImagesList(images: images);
                  } else if (state is ImageParserError) {
                    return Center(child: Text('Ошибка: ${state.message}'));
                  }
                  return const Center(
                    child: Text('Введите URL и нажмите Загрузить'),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LoadedImagesList extends StatelessWidget {
  const _LoadedImagesList({required this.images});

  final List<ImageEntity> images;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: 840),
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 200,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 1.0,
        ),
        itemCount: images.length,
        itemBuilder: (context, index) {
          final image = images[index];

          return Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey),
            ),
            padding: const EdgeInsets.all(8),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Column(
                children: [
                  Expanded(child: CustomNetworkImage(image: image)),
                  const SizedBox(height: 8),
                  if (image.alt != null && image.alt!.isNotEmpty)
                    Text(
                      image.alt!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    child: Text(
                      image.url,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 10),
                      maxLines: 1,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
