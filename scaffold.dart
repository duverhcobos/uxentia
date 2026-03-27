import 'dart:io';

void main() async {
  final features = [
    'catalog', // Orquestador principal
    'basic_inputs',
    'layout_containers',
    'navigation',
    'feedback_interaction',
    'data_visualization',
    'compound_components',
    'styles_themes',
    'full_ui_patterns',
  ];

  final layers = [
    'data/datasources',
    'data/models',
    'data/repositories_impl',
    'domain/entities',
    'domain/repositories',
    'domain/use_cases',
    'presentation/cubit',
    'presentation/screens',
    'presentation/widgets',
  ];

  final coreDirs = [
    'core/constants',
    'core/errors',
    'core/network',
    'core/routes',
    'core/theme',
    'core/utils',
    'core/ui/inputs',
    'core/ui/layout',
    'core/ui/feedback',
  ];

  final allDirs = <String>[];
  allDirs.addAll(coreDirs);

  for (final feature in features) {
    for (final layer in layers) {
      allDirs.add('features/$feature/$layer');
    }
  }

  for (final dir in allDirs) {
    final d = Directory('lib/$dir');
    if (!await d.exists()) {
      await d.create(recursive: true);
    }
    final file = File('${d.path}/.keep');
    if (!await file.exists()) {
      await file.writeAsString('');
    }
  }

  // ignore: avoid_print
  print('Estructura montada con exito.');
}
