import os
import shutil
import re

base_dir = r"c:\Users\Vip\OneDrive\Desktop\New folder\flutter_application_5\lib"

# Define the new structure mapping
# Format: (Original Relative Path, New Relative Path)
moves = [
    # Core
    ("app_translations.dart", "core/localization/app_translations.dart"),
    ("features/explore/theme/trip_mate_theme.dart", "core/theme/trip_mate_theme.dart"),
    ("features/explore/site_model.dart", "core/models/site_model.dart"),
    ("features/profile/user_model.dart", "core/models/user_model.dart"),
    ("widgets/site_card.dart", "core/widgets/site_card.dart"),
    ("features/explore/widgets/step_progress_bar.dart", "features/onboarding/widgets/step_progress_bar.dart"),
    
    # Onboarding
    ("features/explore/controllers/onboarding_controller.dart", "features/onboarding/controllers/onboarding_controller.dart"),
    ("features/explore/controllers/login_controller.dart", "features/onboarding/controllers/login_controller.dart"),
    ("features/explore/controllers/permissions_controller.dart", "features/onboarding/controllers/permissions_controller.dart"),
    ("features/explore/controllers/account_setup_controller.dart", "features/onboarding/controllers/account_setup_controller.dart"),
    ("features/explore/views/gps_trust_screen.dart", "features/onboarding/views/gps_trust_screen.dart"),
    ("features/explore/views/login_screen.dart", "features/onboarding/views/login_screen.dart"),
    ("features/explore/views/permissions_screen.dart", "features/onboarding/views/permissions_screen.dart"),
    ("features/explore/views/account_setup_screen.dart", "features/onboarding/views/account_setup_screen.dart"),
    ("features/explore/views/onboarding_flow.dart", "features/onboarding/views/onboarding_flow.dart"),
    
    # Main Layout
    ("features/main_controller.dart", "features/main_layout/controllers/main_controller.dart"),
    
    # Explore
    ("features/explore/home_screen.dart", "features/explore/views/home_screen.dart"),
    ("features/explore/explore_screen.dart", "features/explore/views/explore_screen.dart"),
    ("features/explore/local_tips_screen.dart", "features/explore/views/local_tips_screen.dart"),
    ("features/explore/favorites_screen.dart", "features/explore/views/favorites_screen.dart"),
    ("features/explore/home_controller.dart", "features/explore/controllers/home_controller.dart"),
    ("features/explore/explore_controller.dart", "features/explore/controllers/explore_controller.dart"),
    ("features/explore/data_controller.dart", "features/explore/controllers/data_controller.dart"),
    
    # Bookings
    ("features/explore/bookings_screen.dart", "features/bookings/views/bookings_screen.dart"),
    ("features/explore/bookings_controller.dart", "features/bookings/controllers/bookings_controller.dart"),
    
    # Checkout
    ("features/explore/checkout_screen.dart", "features/checkout/views/checkout_screen.dart"),
    ("features/explore/checkout_controller.dart", "features/checkout/controllers/checkout_controller.dart"),
    ("features/explore/customize_trip_screen.dart", "features/checkout/views/customize_trip_screen.dart"),
    ("features/explore/customize_trip_controller.dart", "features/checkout/controllers/customize_trip_controller.dart"),
    
    # Events
    ("features/explore/events_screen.dart", "features/events/views/events_screen.dart"),
    
    # Notifications
    ("features/explore/notifications_screen.dart", "features/notifications/views/notifications_screen.dart"),
    ("features/explore/notifications_controller.dart", "features/notifications/controllers/notifications_controller.dart"),
    
    # Site Details
    ("features/explore/site_details_screen.dart", "features/site_details/views/site_details_screen.dart"),
    
    # Map
    ("features/map/map_screen.dart", "features/map/views/map_screen.dart"),
    ("features/map/map_controller.dart", "features/map/controllers/map_controller.dart"),
    
    # Profile
    ("features/profile/profile_screen.dart", "features/profile/views/profile_screen.dart"),
    ("features/profile/profile_controller.dart", "features/profile/controllers/profile_controller.dart"),
    ("features/profile/settings_controller.dart", "features/profile/controllers/settings_controller.dart"),
]

# File to delete
files_to_delete = [
    "features/explore/ondashbord.dart"
]

# Create directories and move files
print("Moving files...")
file_map = {} # Maps base filename to new full package import path

for old, new in moves:
    old_path = os.path.join(base_dir, old.replace('/', os.sep))
    new_path = os.path.join(base_dir, new.replace('/', os.sep))
    
    if os.path.exists(old_path):
        os.makedirs(os.path.dirname(new_path), exist_ok=True)
        shutil.move(old_path, new_path)
        print(f"Moved {old} -> {new}")
        
        filename = os.path.basename(new)
        file_map[filename] = f"package:flutter_application_5/{new}"

for dfile in files_to_delete:
    dpath = os.path.join(base_dir, dfile.replace('/', os.sep))
    if os.path.exists(dpath):
        os.remove(dpath)
        print(f"Deleted {dfile}")

# Also add main.dart to the file map if it's imported
file_map["main.dart"] = "package:flutter_application_5/main.dart"

# We should also handle cases where the file was imported without the package prefix.
# To make it robust, we'll scan all .dart files and replace any import statement that
# ends with a known filename with the new absolute package import.

print("\nUpdating imports...")
for root, dirs, files in os.walk(base_dir):
    for file in files:
        if file.endswith(".dart"):
            filepath = os.path.join(root, file)
            with open(filepath, 'r', encoding='utf-8') as f:
                content = f.read()
            
            # Find all imports
            # e.g., import 'package:something/foo/bar.dart';
            # or import '../../foo/bar.dart';
            
            def replace_import(match):
                import_stmt = match.group(0)
                path_part = match.group(1) # The part inside quotes
                imported_filename = os.path.basename(path_part)
                
                # If the imported filename is in our map, replace the path
                if imported_filename in file_map and not import_stmt.startswith("import 'dart:"):
                    # Don't replace if it's a flutter built-in or a package we don't own
                    if path_part.startswith('package:') and not path_part.startswith('package:flutter_application_5'):
                        return import_stmt
                    return f"import '{file_map[imported_filename]}';"
                
                # We should also remove any export of ondashbord.dart
                if "ondashbord.dart" in path_part:
                    return "// removed ondashbord.dart export"
                
                return import_stmt
            
            # Match import 'something.dart'; or import "something.dart";
            # also export 'something.dart';
            new_content = re.sub(r"(?:import|export)\s+['\"]([^'\"]+)['\"];", replace_import, content)
            
            if new_content != content:
                with open(filepath, 'w', encoding='utf-8') as f:
                    f.write(new_content)
                print(f"Updated imports in {file}")

print("\nCleanup empty directories...")
for root, dirs, files in os.walk(base_dir, topdown=False):
    for dir in dirs:
        dirpath = os.path.join(root, dir)
        if not os.listdir(dirpath):
            os.rmdir(dirpath)
            print(f"Removed empty directory: {dirpath}")

print("Done.")
