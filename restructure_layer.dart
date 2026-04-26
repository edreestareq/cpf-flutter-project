import 'dart:io';

void main() {
  final baseDir = Directory('lib');
  if (!baseDir.existsSync()) {
    print('lib directory not found');
    return;
  }

  final fileMap = <String, String>{};
  final moves = <String, String>{};

  // Find all dart files
  final dartFiles = baseDir.listSync(recursive: true).whereType<File>().where((f) => f.path.endsWith('.dart')).toList();

  for (final file in dartFiles) {
    final path = file.path.replaceAll(r'\', '/');
    final filename = path.split('/').last;

    // Skip main.dart and restructure script itself if it was in lib (it's not)
    if (filename == 'main.dart') {
      fileMap[filename] = 'package:flutter_application_5/main.dart';
      continue;
    }

    String newRelativePath = '';

    if (path.contains('/controllers/')) {
      newRelativePath = 'controllers/$filename';
    } else if (path.contains('/views/') || path.contains('/screens/') || filename.contains('_screen') || filename == 'onboarding_flow.dart') {
      newRelativePath = 'screens/$filename';
    } else if (path.contains('/widgets/')) {
      newRelativePath = 'widgets/$filename';
    } else if (path.contains('/models/')) {
      newRelativePath = 'models/$filename';
    } else if (path.contains('/theme/')) {
      newRelativePath = 'core/theme/$filename';
    } else if (path.contains('/localization/')) {
      newRelativePath = 'core/localization/$filename';
    } else {
      // Keep it where it is
      newRelativePath = path.replaceFirst('lib/', '');
    }

    if (newRelativePath.isNotEmpty) {
      final newFullPath = 'lib/$newRelativePath';
      if (path != newFullPath) {
        moves[path] = newFullPath;
      }
      fileMap[filename] = 'package:flutter_application_5/$newRelativePath';
    }
  }

  print('Moving files...');
  moves.forEach((oldPath, newPath) {
    final oldFile = File(oldPath);
    if (oldFile.existsSync()) {
      final newDir = Directory(File(newPath).parent.path);
      if (!newDir.existsSync()) {
        newDir.createSync(recursive: true);
      }
      oldFile.renameSync(newPath);
      print('Moved $oldPath -> $newPath');
    }
  });

  print('\nUpdating imports...');
  final updatedDartFiles = baseDir.listSync(recursive: true).whereType<File>().where((f) => f.path.endsWith('.dart'));

  final importRegex = RegExp(r"(?:import|export)\s+['\x22]([^'\x22]+)['\x22];");

  for (final file in updatedDartFiles) {
    final content = file.readAsStringSync();
    
    final newContent = content.replaceAllMapped(importRegex, (match) {
      final importStmt = match.group(0)!;
      final pathPart = match.group(1)!;
      final importedFilename = pathPart.split('/').last;
      
      if (fileMap.containsKey(importedFilename) && !importStmt.startsWith("import 'dart:")) {
        if (pathPart.startsWith('package:') && !pathPart.startsWith('package:flutter_application_5')) {
          return importStmt;
        }
        final keyword = importStmt.startsWith('export') ? 'export' : 'import';
        return "$keyword '${fileMap[importedFilename]}';";
      }
      return importStmt;
    });
    
    if (newContent != content) {
      file.writeAsStringSync(newContent);
      print('Updated imports in ${file.path}');
    }
  }

  print('\nCleanup empty directories...');
  final dirs = baseDir.listSync(recursive: true).whereType<Directory>().toList();
  dirs.sort((a, b) => b.path.length.compareTo(a.path.length));
  
  for (final dir in dirs) {
    if (dir.existsSync() && dir.listSync().isEmpty) {
      dir.deleteSync();
      print('Removed empty directory: ${dir.path}');
    }
  }

  print('Done.');
}
