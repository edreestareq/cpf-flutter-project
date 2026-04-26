import 'dart:io';

void main() {
  final baseDir = Directory('lib');
  if (!baseDir.existsSync()) {
    print('lib directory not found');
    return;
  }

  // Format: (Original Relative Path, New Relative Path)
  final moves = [
    // Core
    ['app_translations.dart', 'core/localization/app_translations.dart'],
    ['features/explore/theme/trip_mate_theme.dart', 'core/theme/trip_mate_theme.dart'],
    ['features/explore/site_model.dart', 'core/models/site_model.dart'],
    ['features/profile/user_model.dart', 'core/models/user_model.dart'],
    ['widgets/site_card.dart', 'core/widgets/site_card.dart'],
    ['features/explore/widgets/step_progress_bar.dart', 'features/onboarding/widgets/step_progress_bar.dart'],
    
    // Onboarding
    ['features/explore/controllers/onboarding_controller.dart', 'features/onboarding/controllers/onboarding_controller.dart'],
    ['features/explore/controllers/login_controller.dart', 'features/onboarding/controllers/login_controller.dart'],
    ['features/explore/controllers/permissions_controller.dart', 'features/onboarding/controllers/permissions_controller.dart'],
    ['features/explore/controllers/account_setup_controller.dart', 'features/onboarding/controllers/account_setup_controller.dart'],
    ['features/explore/views/gps_trust_screen.dart', 'features/onboarding/views/gps_trust_screen.dart'],
    ['features/explore/views/login_screen.dart', 'features/onboarding/views/login_screen.dart'],
    ['features/explore/views/permissions_screen.dart', 'features/onboarding/views/permissions_screen.dart'],
    ['features/explore/views/account_setup_screen.dart', 'features/onboarding/views/account_setup_screen.dart'],
    ['features/explore/views/onboarding_flow.dart', 'features/onboarding/views/onboarding_flow.dart'],
    
    // Main Layout
    ['features/main_controller.dart', 'features/main_layout/controllers/main_controller.dart'],
    
    // Explore
    ['features/explore/home_screen.dart', 'features/explore/views/home_screen.dart'],
    ['features/explore/explore_screen.dart', 'features/explore/views/explore_screen.dart'],
    ['features/explore/local_tips_screen.dart', 'features/explore/views/local_tips_screen.dart'],
    ['features/explore/favorites_screen.dart', 'features/explore/views/favorites_screen.dart'],
    ['features/explore/home_controller.dart', 'features/explore/controllers/home_controller.dart'],
    ['features/explore/explore_controller.dart', 'features/explore/controllers/explore_controller.dart'],
    ['features/explore/data_controller.dart', 'features/explore/controllers/data_controller.dart'],
    
    // Bookings
    ['features/explore/bookings_screen.dart', 'features/bookings/views/bookings_screen.dart'],
    ['features/explore/bookings_controller.dart', 'features/bookings/controllers/bookings_controller.dart'],
    
    // Checkout
    ['features/explore/checkout_screen.dart', 'features/checkout/views/checkout_screen.dart'],
    ['features/explore/checkout_controller.dart', 'features/checkout/controllers/checkout_controller.dart'],
    ['features/explore/customize_trip_screen.dart', 'features/checkout/views/customize_trip_screen.dart'],
    ['features/explore/customize_trip_controller.dart', 'features/checkout/controllers/customize_trip_controller.dart'],
    
    // Events
    ['features/explore/events_screen.dart', 'features/events/views/events_screen.dart'],
    
    // Notifications
    ['features/explore/notifications_screen.dart', 'features/notifications/views/notifications_screen.dart'],
    ['features/explore/notifications_controller.dart', 'features/notifications/controllers/notifications_controller.dart'],
    
    // Site Details
    ['features/explore/site_details_screen.dart', 'features/site_details/views/site_details_screen.dart'],
    
    // Map
    ['features/map/map_screen.dart', 'features/map/views/map_screen.dart'],
    ['features/map/map_controller.dart', 'features/map/controllers/map_controller.dart'],
    
    // Profile
    ['features/profile/profile_screen.dart', 'features/profile/views/profile_screen.dart'],
    ['features/profile/profile_controller.dart', 'features/profile/controllers/profile_controller.dart'],
    ['features/profile/settings_controller.dart', 'features/profile/controllers/settings_controller.dart'],
  ];

  final filesToDelete = [
    'features/explore/ondashbord.dart',
  ];

  print('Moving files...');
  final fileMap = <String, String>{};

  for (final move in moves) {
    final oldPath = 'lib/${move[0]}';
    final newPath = 'lib/${move[1]}';
    final oldFile = File(oldPath);
    
    if (oldFile.existsSync()) {
      final newDir = Directory(File(newPath).parent.path);
      if (!newDir.existsSync()) {
        newDir.createSync(recursive: true);
      }
      oldFile.renameSync(newPath);
      print('Moved ${move[0]} -> ${move[1]}');
      
      final filename = move[1].split('/').last;
      fileMap[filename] = 'package:flutter_application_5/${move[1]}';
    }
  }

  for (final dfile in filesToDelete) {
    final file = File('lib/$dfile');
    if (file.existsSync()) {
      file.deleteSync();
      print('Deleted $dfile');
    }
  }

  fileMap['main.dart'] = 'package:flutter_application_5/main.dart';

  print('\nUpdating imports...');
  final dartFiles = baseDir.listSync(recursive: true).whereType<File>().where((f) => f.path.endsWith('.dart'));

  final importRegex = RegExp(r"(?:import|export)\s+['\x22]([^'\x22]+)['\x22];");

  for (final file in dartFiles) {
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
      
      if (pathPart.contains("ondashbord.dart")) {
        return "// removed ondashbord.dart export";
      }
      
      return importStmt;
    });
    
    if (newContent != content) {
      file.writeAsStringSync(newContent);
      print('Updated imports in ${file.path}');
    }
  }

  print('\nCleanup empty directories...');
  // A simple way to clean up empty dirs is to try deleting all dirs, if they are empty it will succeed.
  final dirs = baseDir.listSync(recursive: true).whereType<Directory>().toList();
  // Sort by length descending to delete deepest first
  dirs.sort((a, b) => b.path.length.compareTo(a.path.length));
  
  for (final dir in dirs) {
    if (dir.existsSync() && dir.listSync().isEmpty) {
      dir.deleteSync();
      print('Removed empty directory: ${dir.path}');
    }
  }

  print('Done.');
}
