import 'dart:io';

// ==========================================
// CONFIGURACIÓN (Actualiza estos valores para otros proyectos)
// ==========================================
const String oldName = 'prueba_solid';
const String newName = 'uxentia';

const String oldAppName = 'Prueba Solid';
const String newAppName = 'Uxentia';

const String oldBundleId = 'com.example.prueba_solid';
const String newBundleId = 'com.uxentia.app';
// ==========================================

void main() async {
  final dir = Directory.current;
  
  print('Iniciando renombrado de \$oldName a \$newName...');

  // Busca los archivos a modificar omitiendo carpetas no relevantes/binarias
  final files = dir.listSync(recursive: true).whereType<File>().where((f) {
    final path = f.path.replaceAll('\\\\', '/');
    return !path.contains('/.git/') && 
           !path.contains('/build/') && 
           !path.contains('/.dart_tool/') && 
           !path.contains('/linux/flutter/ephemeral/') &&
           !path.contains('/windows/flutter/ephemeral/') &&
           !path.contains('/.symlinks/') &&
           !path.contains('/ios/Pods/') &&
           !path.contains('/macos/Pods/') &&
           !path.endsWith('.png') && 
           !path.endsWith('.jpg') && 
           !path.endsWith('.ico') && 
           !path.endsWith('.bin') && 
           !path.endsWith('.lock') && 
           !path.endsWith('.so') && 
           !path.endsWith('.dll') && 
           !path.endsWith('.jar') && 
           !path.endsWith('.class') && 
           !path.endsWith('.dex') && 
           !path.endsWith('.apk') && 
           !path.endsWith('.aab') && 
           !path.endsWith('.zip') && 
           !path.endsWith('.tar') && 
           !path.endsWith('.gz') &&
           !path.endsWith('rename_script.dart'); // Evita reescribir este mismo script
  });

  int updatedCount = 0;

  for (final file in files) {
    try {
      String content = await file.readAsString();
      bool changed = false;
      
      if (content.contains(oldName)) {
        content = content.replaceAll(oldName, newName);
        changed = true;
      }
      if (content.contains(oldAppName)) {
        content = content.replaceAll(oldAppName, newAppName);
        changed = true;
      }
      if (content.contains(oldBundleId)) {
        content = content.replaceAll(oldBundleId, newBundleId);
        changed = true;
      }
      // Opcional: manejar CamelCase si es necesario (ej: pruebaSolid -> uxentia)
      if (content.contains('pruebaSolid')) {
        content = content.replaceAll('pruebaSolid', 'uxentia');
        changed = true;
      }
      
      if (changed) {
        await file.writeAsString(content);
        print('Actualizado: \${file.path}');
        updatedCount++;
      }
    } catch(e) {
      // Ignorar archivos binarios o que no se pueden leer como texto
    }
  }
  
  print('Archivos de texto actualizados: \$updatedCount');

  // Mover carpetas de Android (Kotlin o Java)
  await _moveAndroidPackage(dir, 'kotlin', oldBundleId, newBundleId);
  await _moveAndroidPackage(dir, 'java', oldBundleId, newBundleId);
  
  print('¡Renombrado completado con éxito!');
}

Future<void> _moveAndroidPackage(Directory rootDir, String lang, String oldId, String newId) async {
  final oldPath = oldId.replaceAll('.', '/');
  final newPath = newId.replaceAll('.', '/');
  
  final basePath = '\${rootDir.path}/android/app/src/main/\$lang'.replaceAll('\\\\', '/');
  final oldFolder = Directory('\$basePath/\$oldPath');
  final newFolder = Directory('\$basePath/\$newPath');

  if (oldFolder.existsSync()) {
    print('Moviendo directorio Android (\$lang): \$oldId -> \$newId');
    
    if (!newFolder.existsSync()) {
      await newFolder.create(recursive: true);
    }

    final entities = oldFolder.listSync();
    for (var entity in entities) {
      if (entity is File) {
        final newFilePath = '\${newFolder.path}/\${entity.uri.pathSegments.last}';
        
        // Actualizar el package name dentro del archivo (MainActivity.kt o MainActivity.java)
        String content = await entity.readAsString();
        content = content.replaceAll('package \$oldId', 'package \$newId');
        
        final newFile = File(newFilePath);
        await newFile.writeAsString(content);
        await entity.delete();
      }
    }
    
    // Intentar borrar las carpetas vacías antiguas
    try {
      var currentDir = oldFolder;
      while (currentDir.path.replaceAll('\\\\', '/') != basePath) {
        if (currentDir.listSync().isEmpty) {
          await currentDir.delete();
          currentDir = currentDir.parent;
        } else {
          break;
        }
      }
    } catch (e) {
      print('Aviso: No se pudo eliminar alguna carpeta antigua vacía.');
    }
  }
}
