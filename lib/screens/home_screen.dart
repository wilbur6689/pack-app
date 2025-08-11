import 'package:flutter/material.dart';
import '../database/hive_helper.dart';
import '../models/family_member.dart';
import '../utils/constants.dart';
import 'checklist_screen.dart';
import 'family_members_screen.dart';
import 'saved_lists_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final HiveHelper _hiveHelper = HiveHelper();
  List<FamilyMember> _familyMembers = [];
  FamilyMember? _selectedMember;
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadFamilyMembers();
  }

  Future<void> _loadFamilyMembers() async {
    try {
      setState(() {
        _isLoading = true;
        _error = null;
      });

      final members = await _hiveHelper.getAllFamilyMembers();
      setState(() {
        _familyMembers = members;
        if (members.isNotEmpty && _selectedMember == null) {
          _selectedMember = members.first;
        }
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = 'Failed to load family members: $e';
        _isLoading = false;
      });
    }
  }

  Future<void> _navigateToChecklist() async {
    if (_selectedMember == null) return;

    try {
      // Ensure user list exists
      await _hiveHelper.createUserList(_selectedMember!.name);
      
      if (mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ChecklistScreen(
              familyMember: _selectedMember!,
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    }
  }

  Future<Map<String, int>> _getStats() async {
    if (_selectedMember == null) {
      return {'total': 0, 'packed': 0, 'unpacked': 0};
    }

    try {
      final allItems = await _hiveHelper.getUserListItems(_selectedMember!.name);
      final visibleItems = allItems.where((item) => !item.isHidden).toList();
      final packedItems = visibleItems.where((item) => item.isPacked).toList();
      
      return {
        'total': visibleItems.length,
        'packed': packedItems.length,
        'unpacked': visibleItems.length - packedItems.length,
      };
    } catch (e) {
      debugPrint('Error getting stats: $e');
    }
    
    return {'total': 0, 'packed': 0, 'unpacked': 0};
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Packing Checklist'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.error_outline,
                        size: 64,
                        color: Theme.of(context).colorScheme.error,
                      ),
                      const SizedBox(height: AppConstants.defaultPadding),
                      Text(
                        _error!,
                        style: Theme.of(context).textTheme.bodyLarge,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: AppConstants.defaultPadding),
                      ElevatedButton(
                        onPressed: _loadFamilyMembers,
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                )
              : _familyMembers.isEmpty
                  ? _buildEmptyState()
                  : _buildHomeContent(),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.family_restroom,
            size: 100,
            color: Colors.grey,
          ),
          const SizedBox(height: AppConstants.defaultPadding),
          Text(
            'No Family Members',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: AppConstants.smallPadding),
          Text(
            'Add family members to start creating packing lists',
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppConstants.largePadding),
          ElevatedButton.icon(
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const FamilyMembersScreen(),
                ),
              );
              // Always refresh family members when returning from family members screen
              _loadFamilyMembers();
            },
            icon: const Icon(Icons.add),
            label: const Text(AppStrings.addFamilyMember),
          ),
        ],
      ),
    );
  }

  Widget _buildHomeContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppConstants.defaultPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildUserSelector(),
          const SizedBox(height: AppConstants.defaultPadding),
          _buildStatsCard(),
          const SizedBox(height: AppConstants.largePadding),
          _buildQuickActions(),
        ],
      ),
    );
  }

  Widget _buildWelcomeCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.luggage,
                  size: AppConstants.largeIconSize,
                  color: AppConstants.primaryColor,
                ),
                const SizedBox(width: AppConstants.smallPadding),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppConstants.appName,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      Text(
                        'Keep track of your packing items',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUserSelector() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Select Family Member',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: AppConstants.smallPadding),
            DropdownButton<FamilyMember>(
              isExpanded: true,
              value: _selectedMember,
              hint: const Text('Choose a family member'),
              items: _familyMembers.map((member) {
                return DropdownMenuItem<FamilyMember>(
                  value: member,
                  child: Row(
                    children: [
                      Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          color: member.color != null 
                              ? Color(int.parse(member.color!.replaceFirst('#', '0xFF')))
                              : AppConstants.primaryColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: AppConstants.smallPadding),
                      Expanded(child: Text(member.name)),
                    ],
                  ),
                );
              }).toList(),
              onChanged: (FamilyMember? newValue) {
                setState(() {
                  _selectedMember = newValue;
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsCard() {
    return FutureBuilder<Map<String, int>>(
      future: _getStats(),
      builder: (context, snapshot) {
        final stats = snapshot.data ?? {'total': 0, 'packed': 0, 'unpacked': 0};
        final completion = stats['total']! > 0 
            ? stats['packed']! / stats['total']!
            : 0.0;

        return Card(
          child: Padding(
            padding: const EdgeInsets.all(AppConstants.defaultPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Packing Progress',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: AppConstants.defaultPadding),
                LinearProgressIndicator(
                  value: completion,
                  backgroundColor: Colors.grey[300],
                  valueColor: AlwaysStoppedAnimation<Color>(
                    completion == 1.0 ? AppConstants.packedColor : AppConstants.primaryColor,
                  ),
                ),
                const SizedBox(height: AppConstants.defaultPadding),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildStatItem('Total', stats['total']!, Icons.list_alt),
                    _buildStatItem('Packed', stats['packed']!, Icons.check_circle),
                    _buildStatItem('Remaining', stats['unpacked']!, Icons.radio_button_unchecked),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildStatItem(String label, int value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: AppConstants.primaryColor),
        const SizedBox(height: 4),
        Text(
          value.toString(),
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }

  Widget _buildQuickActions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Actions',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: AppConstants.defaultPadding),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          crossAxisSpacing: AppConstants.defaultPadding,
          mainAxisSpacing: AppConstants.defaultPadding,
          childAspectRatio: 1.2,
          children: [
            _buildActionCard(
              title: AppStrings.checklist,
              icon: Icons.checklist,
              color: AppConstants.primaryColor,
              onTap: _selectedMember != null ? _navigateToChecklist : null,
            ),
            _buildActionCard(
              title: AppStrings.familyMembers,
              icon: Icons.family_restroom,
              color: Colors.orange,
              onTap: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const FamilyMembersScreen(),
                  ),
                );
                // Always refresh family members when returning from family members screen
                _loadFamilyMembers();
              },
            ),
            _buildActionCard(
              title: AppStrings.savedLists,
              icon: Icons.bookmark,
              color: Colors.green,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SavedListsScreen(),
                  ),
                );
              },
            ),
            _buildActionCard(
              title: 'Settings',
              icon: Icons.settings,
              color: Colors.grey,
              onTap: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SettingsScreen(),
                  ),
                );
              },
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionCard({
    required String title,
    required IconData icon,
    required Color color,
    VoidCallback? onTap,
  }) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.defaultPadding),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: AppConstants.largeIconSize,
                color: onTap != null ? color : Colors.grey,
              ),
              const SizedBox(height: AppConstants.smallPadding),
              Text(
                title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: onTap != null ? color : Colors.grey,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}