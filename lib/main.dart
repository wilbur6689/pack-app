import 'package:flutter/material.dart';
import 'database/hive_helper.dart';
import 'database/seed_data.dart';
import 'models/family_member.dart';
import 'screens/home_screen.dart';
import 'screens/checklist_screen.dart';
import 'screens/family_members_screen.dart';
import 'screens/saved_lists_screen.dart';
import 'utils/constants.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      theme: AppTheme.lightTheme,
      initialRoute: AppConstants.homeRoute,
      routes: {
        AppConstants.homeRoute: (context) => const AppInitializer(),
        AppConstants.familyMembersRoute: (context) => const FamilyMembersScreen(),
        AppConstants.savedListsRoute: (context) => const SavedListsScreen(),
      },
      debugShowCheckedModeBanner: false,
    );
  }
}

class AppInitializer extends StatefulWidget {
  const AppInitializer({super.key});

  @override
  State<AppInitializer> createState() => _AppInitializerState();
}

class _AppInitializerState extends State<AppInitializer> {
  final HiveHelper _hiveHelper = HiveHelper();
  bool _isInitialized = false;
  String _status = 'Initializing database...';
  String? _error;

  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    try {
      setState(() {
        _status = 'Initializing Hive database...';
        _error = null;
      });

      // Initialize Hive
      await HiveHelper.init();

      setState(() {
        _status = 'Loading categories and items...';
      });

      // Check if data already exists
      final categories = await _hiveHelper.getAllCategories();
      if (categories.isEmpty) {
        setState(() {
          _status = 'Setting up initial data...';
        });
        
        // Insert seed data
        await SeedData.insertAllData();
      }

      // Check if family member exists
      final familyMembers = await _hiveHelper.getAllFamilyMembers();
      if (familyMembers.isEmpty) {
        setState(() {
          _status = 'Creating default user...';
        });
        
        // Create the default family member
        final member = FamilyMember(
          name: 'Phillip Willis',
          color: '#2196F3',
        );
        await _hiveHelper.insertFamilyMember(member);

        // Create the packing list for this member
        await _hiveHelper.createUserList(member.name);
      }

      setState(() {
        _isInitialized = true;
        _status = 'Ready!';
      });

      // Small delay to show the success message
      await Future.delayed(const Duration(milliseconds: 500));
      
      // Navigate to home screen
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const HomeScreen()),
        );
      }

    } catch (e) {
      setState(() {
        _error = 'Failed to initialize app: $e';
        _status = 'Initialization failed';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppConstants.primaryColor.withOpacity(0.1),
              Colors.white,
            ],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // App logo/icon
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: AppConstants.primaryColor,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: AppConstants.primaryColor.withOpacity(0.3),
                      spreadRadius: 0,
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.luggage,
                  size: 60,
                  color: Colors.white,
                ),
              ),
              
              const SizedBox(height: AppConstants.largePadding),
              
              // App title
              Text(
                AppConstants.appName,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppConstants.primaryColor,
                ),
              ),
              
              Text(
                'Keep track of your packing items',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Colors.grey[600],
                ),
              ),
              
              const SizedBox(height: AppConstants.largePadding * 2),
              
              // Loading indicator or error
              if (_error != null) ...[
                Icon(
                  Icons.error_outline,
                  size: 48,
                  color: Theme.of(context).colorScheme.error,
                ),
                const SizedBox(height: AppConstants.defaultPadding),
                Text(
                  _error!,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Theme.of(context).colorScheme.error,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppConstants.defaultPadding),
                ElevatedButton(
                  onPressed: _initializeApp,
                  child: const Text('Retry'),
                ),
              ] else ...[
                const CircularProgressIndicator(),
                const SizedBox(height: AppConstants.defaultPadding),
                Text(
                  _status,
                  style: Theme.of(context).textTheme.bodyLarge,
                  textAlign: TextAlign.center,
                ),
                if (_isInitialized)
                  Container(
                    margin: const EdgeInsets.only(top: AppConstants.defaultPadding),
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppConstants.defaultPadding,
                      vertical: AppConstants.smallPadding,
                    ),
                    decoration: BoxDecoration(
                      color: AppConstants.packedColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: AppConstants.packedColor.withOpacity(0.3),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.check_circle,
                          color: AppConstants.packedColor,
                          size: 16,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          'Philippines trip data loaded!',
                          style: TextStyle(
                            color: AppConstants.packedColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
              
              const SizedBox(height: AppConstants.largePadding * 2),
              
              // Version info
              Text(
                'Version ${AppConstants.appVersion}',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.grey[500],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

