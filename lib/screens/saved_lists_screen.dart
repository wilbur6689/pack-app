import 'package:flutter/material.dart';
import '../database/hive_helper.dart';
import '../models/saved_list.dart';
import '../utils/constants.dart';

class SavedListsScreen extends StatefulWidget {
  const SavedListsScreen({super.key});

  @override
  State<SavedListsScreen> createState() => _SavedListsScreenState();
}

class _SavedListsScreenState extends State<SavedListsScreen> {
  final HiveHelper _hiveHelper = HiveHelper();
  List<SavedList> _savedLists = [];
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadSavedLists();
  }

  Future<void> _loadSavedLists() async {
    try {
      setState(() {
        _isLoading = true;
        _error = null;
      });

      final lists = await _hiveHelper.getSavedLists();
      setState(() {
        _savedLists = lists;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = 'Failed to load saved lists: $e';
        _isLoading = false;
      });
    }
  }

  Future<void> _deleteSavedList(SavedList savedList) async {
    try {
      await savedList.delete();
      _loadSavedLists();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('List deleted successfully')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error deleting list: $e')),
        );
      }
    }
  }

  void _viewSavedListDetails(SavedList savedList) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('${savedList.familyMemberName} - Saved List'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Saved: ${_formatDate(savedList.savedAt)}'),
            const SizedBox(height: 8),
            if (savedList.notes?.isNotEmpty == true) ...[
              const Text('Notes:', style: TextStyle(fontWeight: FontWeight.bold)),
              Text(savedList.notes!),
              const SizedBox(height: 8),
            ],
            const Text('Packed Items:', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            if (savedList.packedItems.isEmpty)
              const Text('No items were packed')
            else
              ...savedList.packedItems.map((item) => Padding(
                padding: const EdgeInsets.only(left: 16, bottom: 2),
                child: Text('• $item'),
              )),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Saved Lists'),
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
                      const SizedBox(height: 16),
                      Text(
                        _error!,
                        style: Theme.of(context).textTheme.bodyLarge,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: _loadSavedLists,
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                )
              : _savedLists.isEmpty
                  ? const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.bookmark_border,
                            size: 64,
                            color: Colors.grey,
                          ),
                          SizedBox(height: 16),
                          Text(
                            'No saved lists yet',
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.grey,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Save your packing lists from the checklist screen',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: _savedLists.length,
                      itemBuilder: (context, index) {
                        final savedList = _savedLists[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 8),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: AppConstants.primaryColor,
                              child: Text(
                                savedList.familyMemberName.substring(0, 1).toUpperCase(),
                                style: const TextStyle(color: Colors.white),
                              ),
                            ),
                            title: Text(savedList.familyMemberName),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Saved: ${_formatDate(savedList.savedAt)}'),
                                Text('${savedList.packedItems.length} items packed'),
                                if (savedList.notes?.isNotEmpty == true)
                                  Text(
                                    savedList.notes!,
                                    style: const TextStyle(fontStyle: FontStyle.italic),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                              ],
                            ),
                            trailing: PopupMenuButton(
                              itemBuilder: (context) => [
                                const PopupMenuItem(
                                  value: 'view',
                                  child: Row(
                                    children: [
                                      Icon(Icons.visibility),
                                      SizedBox(width: 8),
                                      Text('View Details'),
                                    ],
                                  ),
                                ),
                                const PopupMenuItem(
                                  value: 'delete',
                                  child: Row(
                                    children: [
                                      Icon(Icons.delete, color: Colors.red),
                                      SizedBox(width: 8),
                                      Text('Delete', style: TextStyle(color: Colors.red)),
                                    ],
                                  ),
                                ),
                              ],
                              onSelected: (value) {
                                if (value == 'view') {
                                  _viewSavedListDetails(savedList);
                                } else if (value == 'delete') {
                                  _deleteSavedList(savedList);
                                }
                              },
                            ),
                            onTap: () => _viewSavedListDetails(savedList),
                          ),
                        );
                      },
                    ),
    );
  }
}