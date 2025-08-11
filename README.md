# Flutter Packing Checklist App

A Flutter mobile application for creating and managing packing checklists for multiple family members. The app allows users to create personalized packing lists, track packed/unpacked items, and save list snapshots for future reference.

## Features

- **Multi-User Support**: Create family members with custom names and colors
- **Smart Organization**: Pre-populated items organized by categories (Clothing, Toiletries, Electronics, Documents, Medications, Entertainment, Travel Gear)
- **Visual Feedback**: Tap items to mark as packed with green background and strikethrough
- **Flexible Filtering**: Show all items or filter to display only unpacked items
- **List Management**: Hide/unhide items, adjust quantities, and organize by collapsible categories
- **List Persistence**: Save list snapshots with optional notes for future reference
- **Cross-Session Storage**: Maintain data and active user preferences across app restarts

## Quick Start

**Important**: All Flutter commands must be run from the `packing_checklist` directory where `pubspec.yaml` is located.

1. **Navigate to Project Directory**
   ```bash
   cd packing_checklist
   ```

2. **Install Flutter Dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate Hive Adapters** (if needed)
   ```bash
   flutter packages pub run build_runner build
   ```

4. **Run on Device/Simulator**
   ```bash
   flutter run                    # Debug mode (default)
   flutter run --profile         # Performance testing
   flutter run --release         # Release mode
   flutter run -d linux          # Desktop (full database support)
   flutter run -d chrome         # Web (UI only, no database)
   ```

## Development & Building

### Development Commands
- **Hot Reload**: Save files or press 'r' in terminal
- **Testing**: `flutter test`
- **Linting**: Automatic with analysis_options.yaml

### Building for Android
```bash
# Debug APK (fastest, for testing)
flutter build apk --debug

# Release APK (optimized, for distribution)  
flutter build apk --release

# App Bundle for Google Play Store
flutter build appbundle --release
```

### Platform Support
- **Mobile (Android/iOS)**: Full functionality with Hive database
- **Desktop (Linux/Windows/macOS)**: Full functionality, ideal for development  
- **Web**: Full functionality with Hive database (works on all platforms!)

**✅ Cross-Platform Database**: Now uses Hive instead of SQLite, enabling full functionality on all platforms including web browsers.

### Testing Database
- Full database functionality works on **all platforms**: mobile, desktop, and web
- No platform restrictions - test on any device or browser

### Live Testing on Phone with Logs
For real-time development and debugging on your phone:

1. **Enable Developer Mode on Phone**
   - Go to Settings → About Phone
   - Tap "Build Number" 7 times
   - Go back to Settings → Developer Options
   - Enable "USB Debugging"

2. **Connect Phone and Run**
   ```bash
   # Connect phone via USB cable and navigate to project directory
   cd packing_checklist
   flutter devices                # Verify phone is detected
   flutter run                    # Run app with live logs
   ```

3. **View Live Logs**
   - All `print()` statements appear in terminal
   - Database operations show in real-time
   - Hot reload: Press 'r' to update app instantly
   - Hot restart: Press 'R' for full restart

4. **Alternative Log Viewing**
   ```bash
   flutter logs                   # View logs from installed APK
   adb logcat | grep flutter      # System-level Flutter logs
   ```

## App Overview

The Packing Checklist App helps families organize travel preparation by providing personalized, reusable packing lists. Each family member gets their own colored profile and customizable checklist, making it easy to track what's packed and what's still needed.

### Core Categories
- **Clothing**: Weather-appropriate garments and accessories
- **Toiletries**: Personal hygiene and grooming items
- **Electronics**: Devices, chargers, and tech accessories
- **Documents**: ID, tickets, insurance, and important papers
- **Medications**: Prescription and over-the-counter medicines
- **Entertainment**: Books, games, and leisure items
- **Travel Gear**: Luggage, travel pillows, and journey essentials

### User Workflow
1. **Setup Family**: Add family members with names and colors
2. **Create Lists**: Generate personalized packing lists per person
3. **Pack Items**: Tap items to mark as packed with visual feedback
4. **Filter & Organize**: Use filters to focus on unpacked items
5. **Save Progress**: Create snapshots of completed lists for future trips

## Architecture

Built with Flutter for cross-platform mobile development. Uses Hive for cross-platform NoSQL data persistence, Provider for state management, and SharedPreferences for user settings.

### Database Schema (Hive Boxes)
- `categories` - Packing item categories
- `family_members` - User profiles with names and colors  
- `items` - Master template items linked to categories by name
- `user_list_items` - Items in user lists with packed status (linked by family member name)
- `saved_lists` - Snapshots of completed lists for review

### Key Dependencies
- `hive` & `hive_flutter` - Cross-platform NoSQL database
- `provider` - State management
- `shared_preferences` - User preference storage
- `build_runner` & `hive_generator` - Code generation for type adapters

## Testing Checklist

- [ ] Database creation and seeding with default items
- [ ] Pack/unpack items with visual feedback (green background, strikethrough)
- [ ] Filter toggle showing only unpacked items
- [ ] Hide/unhide items from list with long press
- [ ] Create multiple family members with custom names/colors
- [ ] Switch between user lists and maintain separate states
- [ ] Save list snapshots with optional notes
- [ ] Data persistence across app restarts
- [ ] Active user preference storage
- [ ] Handle edge cases (empty lists, no family members)

See `../CLAUDE.md` for detailed development documentation and implementation priorities.

## License

MIT
