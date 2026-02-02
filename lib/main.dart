import 'package:book_toscrape_flutter/di.dart' as di;
import 'package:book_toscrape_flutter/presentation/pages/image_parser_page.dart';
import 'package:flutter/material.dart';

void main() {
  di.configureInjection();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Image Parser', home: const ImageParserPage());
  }
}
