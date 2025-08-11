import 'package:flutter/material.dart';
import '../database/hive_helper.dart';
import '../models/family_member.dart';
import '../models/user_list_item.dart';
import '../utils/constants.dart';
import '../widgets/checklist_item_tile.dart';
import '../widgets/category_section.dart';
import '../widgets/filter_button.dart';

class ChecklistScreen extends StatefulWidget {
  final FamilyMember familyMember;

  const ChecklistScreen({
    super.key,
    required this.familyMember,
  });

  @override
  State<ChecklistScreen> createState() => _ChecklistScreenState();
}

class _ChecklistScreenState extends State<ChecklistScreen> {
  final HiveHelper _hiveHelper = HiveHelper();
  List<UserListItem> _items = [];
  Map<String, List<UserListItem>> _groupedItems = {};
  bool _showOnlyUnpacked = false;
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadItems();
  }

  Future<void> _loadItems() async {
    try {
      setState(() {
        _isLoading = true;
        _error = null;
      });

      List<UserListItem> items;
      if (_showOnlyUnpacked) {
        items = await _hiveHelper.getUnpackedItems(widget.familyMember.name);
      } else {
        items = await _hiveHelper.getUserListItems(widget.familyMember.name);
      }

      setState(() {
        _items = items;
        _groupedItems = _groupItemsByCategory(items);
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = 'Failed to load items: $e';
        _isLoading = false;
      });
    }
  }

  Map<String, List<UserListItem>> _groupItemsByCategory(List<UserListItem> items) {
    final grouped = <String, List<UserListItem>>{};
    for (final item in items) {
      if (!grouped.containsKey(item.categoryName)) {
        grouped[item.categoryName] = [];
      }
      grouped[item.categoryName]!.add(item);
    }
    return grouped;
  }

  Future<void> _toggleItemPacked(UserListItem item) async {
    try {
      await _hiveHelper.toggleItemPacked(item);
      await _loadItems();
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              item.isPacked 
                  ? '${item.itemName} marked as unpacked'
                  : '${item.itemName} marked as packed',
            ),
            duration: const Duration(seconds: 2),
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

  Future<void> _toggleItemVisibility(UserListItem item) async {
    try {
      await _hiveHelper.toggleItemVisibility(item);
      await _loadItems();
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              item.isHidden 
                  ? '${item.itemName} unhidden'
                  : '${item.itemName} hidden',
            ),
            duration: const Duration(seconds: 2),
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

  void _toggleFilter() {
    setState(() {
      _showOnlyUnpacked = !_showOnlyUnpacked;
    });
    _loadItems();
  }

  Future<void> _saveList() async {
    final notes = await _showNotesDialog();
    if (notes != null) {
      try {
        await _hiveHelper.saveListSnapshot(widget.familyMember.name, notes);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('List saved successfully!'),
              backgroundColor: AppConstants.packedColor,
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error saving list: $e')),
          );
        }
      }
    }
  }

  Future<String?> _showNotesDialog() async {
    String notes = '';
    return showDialog<String>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text(AppStrings.addNotes),
          content: TextField(
            onChanged: (value) => notes = value,
            decoration: const InputDecoration(
              hintText: 'Add any notes about this packing list...',
              border: OutlineInputBorder(),
            ),
            maxLines: 3,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text(AppStrings.cancel),
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(notes),
              child: const Text(AppStrings.save),
            ),
          ],
        );
      },
    );
  }

  void _showItemOptions(UserListItem item) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(
                item.isPacked ? Icons.radio_button_unchecked : Icons.check_circle,
              ),
              title: Text(
                item.isPacked ? AppStrings.markAsUnpacked : AppStrings.markAsPacked,
              ),
              onTap: () {
                Navigator.pop(context);
                _toggleItemPacked(item);
              },
            ),
            ListTile(
              leading: Icon(
                item.isHidden ? Icons.visibility : Icons.visibility_off,
              ),
              title: Text(
                item.isHidden ? AppStrings.unhideItem : AppStrings.hideItem,
              ),
              onTap: () {
                Navigator.pop(context);
                _toggleItemVisibility(item);
              },
            ),
            ListTile(
              leading: const Icon(Icons.edit),
              title: const Text('Edit Quantity'),
              onTap: () {
                Navigator.pop(context);
                _showQuantityDialog(item);
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> _showQuantityDialog(UserListItem item) async {
    final currentQuantity = item.customQuantity ?? 1;
    int newQuantity = currentQuantity;

    final result = await showDialog<int>(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: Text('Edit Quantity - ${item.itemName}'),
              content: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: newQuantity > 1 ? () {
                      setState(() => newQuantity--);
                    } : null,
                    icon: const Icon(Icons.remove),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      newQuantity.toString(),
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                  IconButton(
                    onPressed: newQuantity < 99 ? () {
                      setState(() => newQuantity++);
                    } : null,
                    icon: const Icon(Icons.add),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text(AppStrings.cancel),
                ),
                ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(newQuantity),
                  child: const Text(AppStrings.save),
                ),
              ],
            );
          },
        );
      },
    );

    if (result != null && result != currentQuantity) {
      // Update quantity in database - you'll need to implement this method
      // await _dbHelper.updateItemQuantity(item.id!, result);
      // _loadItems();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.familyMember.name),
            if (_items.isNotEmpty)
              Text(
                '${_items.where((i) => i.isPacked && !i.isHidden).length} of ${_items.where((i) => !i.isHidden).length} packed',
                style: Theme.of(context).textTheme.bodySmall,
              ),
          ],
        ),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          FilterButton(
            isFiltered: _showOnlyUnpacked,
            onPressed: _toggleFilter,
          ),
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: _saveList,
          ),
        ],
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
                        onPressed: _loadItems,
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                )
              : _items.isEmpty
                  ? _buildEmptyState()
                  : _buildChecklistContent(),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.checklist,
            size: 100,
            color: Colors.grey,
          ),
          const SizedBox(height: AppConstants.defaultPadding),
          Text(
            _showOnlyUnpacked ? 'All items packed!' : 'No items found',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: AppConstants.smallPadding),
          Text(
            _showOnlyUnpacked 
                ? 'Great job! All items are packed.'
                : 'No packing items available.',
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildChecklistContent() {
    if (_groupedItems.isEmpty) {
      return _buildEmptyState();
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppConstants.defaultPadding),
      itemCount: _groupedItems.keys.length,
      itemBuilder: (context, index) {
        final categoryName = _groupedItems.keys.elementAt(index);
        final categoryItems = _groupedItems[categoryName]!;

        return CategorySection(
          categoryName: categoryName,
          categoryIcon: AppConstants.categoryIcons[categoryName],
          items: categoryItems,
          onItemTap: _toggleItemPacked, // Restore tap-to-toggle functionality
          onItemLongPress: _showItemOptions,
        );
      },
    );
  }
}