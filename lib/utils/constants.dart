import 'package:flutter/material.dart';

class AppConstants {
  // App Information
  static const String appName = 'Packing Checklist';
  static const String appVersion = '1.0.0';
  
  // Colors
  static const Color primaryColor = Colors.deepPurple;
  static const Color secondaryColor = Colors.deepPurpleAccent;
  static const Color packedColor = Colors.green;
  static const Color unpackedColor = Colors.grey;
  static const Color essentialColor = Colors.orange;
  
  // Sizes
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  static const double borderRadius = 8.0;
  
  // Text Styles
  static const TextStyle headingStyle = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
  );
  
  static const TextStyle subHeadingStyle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
  );
  
  static const TextStyle bodyStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
  );
  
  // Icon Sizes
  static const double smallIconSize = 18.0;
  static const double defaultIconSize = 24.0;
  static const double largeIconSize = 32.0;
  
  // Animation Durations
  static const Duration quickAnimation = Duration(milliseconds: 200);
  static const Duration normalAnimation = Duration(milliseconds: 300);
  static const Duration slowAnimation = Duration(milliseconds: 500);
  
  // Routes
  static const String homeRoute = '/';
  static const String checklistRoute = '/checklist';
  static const String familyMembersRoute = '/family-members';
  static const String savedListsRoute = '/saved-lists';
  
  // Database
  static const String databaseName = 'packing_checklist.db';
  static const int databaseVersion = 1;
  
  // Shared Preferences Keys
  static const String activeUserKey = 'active_user_id';
  static const String activeListKey = 'active_list_id';
  static const String firstLaunchKey = 'first_launch';
  
  // Messages
  static const String loadingMessage = 'Loading...';
  static const String noDataMessage = 'No data available';
  static const String errorMessage = 'Something went wrong';
  static const String successMessage = 'Success!';
  
  // Category Icons Map
  static const Map<String, String> categoryIcons = {
    'Clothes': '👔',
    'Toiletries': '🧴',
    'C-PAP Equipment': '😴',
    'Electrical Supplies': '🔌',
    'Laptop & Supplies': '💻',
    'Medications': '💊',
    'International Travel Essentials': '✈️',
    'Entertainment': '🎮',
    'Travel Gear': '🎒',
    'Documents': '📄',
    'Electronics': '📱',
  };
  
  // Default Colors for Family Members
  static const List<String> defaultMemberColors = [
    '#2196F3', // Blue
    '#4CAF50', // Green
    '#FF9800', // Orange
    '#E91E63', // Pink
    '#9C27B0', // Purple
    '#FF5722', // Deep Orange
    '#607D8B', // Blue Grey
    '#795548', // Brown
  ];
}

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppConstants.primaryColor,
        brightness: Brightness.light,
      ),
      useMaterial3: true,
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.borderRadius),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.borderRadius),
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: AppConstants.defaultPadding,
            vertical: AppConstants.smallPadding,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.borderRadius),
        ),
        contentPadding: const EdgeInsets.all(AppConstants.defaultPadding),
      ),
    );
  }
}

class AppStrings {
  // Navigation
  static const String home = 'Home';
  static const String checklist = 'Checklist';
  static const String familyMembers = 'Family Members';
  static const String savedLists = 'Saved Lists';
  
  // Actions
  static const String add = 'Add';
  static const String create = 'Create';
  static const String edit = 'Edit';
  static const String delete = 'Delete';
  static const String save = 'Save';
  static const String cancel = 'Cancel';
  static const String ok = 'OK';
  static const String close = 'Close';
  static const String filter = 'Filter';
  static const String showAll = 'Show All';
  static const String showUnpacked = 'Show Unpacked';
  static const String hide = 'Hide';
  static const String unhide = 'Unhide';
  
  // Checklist
  static const String packingList = 'Packing List';
  static const String packed = 'Packed';
  static const String unpacked = 'Unpacked';
  static const String essential = 'Essential';
  static const String quantity = 'Quantity';
  static const String markAsPacked = 'Mark as Packed';
  static const String markAsUnpacked = 'Mark as Unpacked';
  static const String hideItem = 'Hide Item';
  static const String unhideItem = 'Unhide Item';
  
  // Family Members
  static const String addFamilyMember = 'Add Family Member';
  static const String memberName = 'Member Name';
  static const String selectColor = 'Select Color';
  static const String createNewList = 'Create New List';
  
  // Saved Lists
  static const String saveList = 'Save List';
  static const String savedOn = 'Saved on';
  static const String notes = 'Notes';
  static const String addNotes = 'Add Notes';
  
  // Validation
  static const String pleaseEnterName = 'Please enter a name';
  static const String nameCannotBeEmpty = 'Name cannot be empty';
  
  // Progress
  static const String itemsPacked = 'items packed';
  static const String of = 'of';
  static const String complete = 'Complete!';
  
  // Confirmation
  static const String confirmDelete = 'Are you sure you want to delete this item?';
  static const String confirmHide = 'Are you sure you want to hide this item?';
  static const String confirmSave = 'Save current list state?';
}