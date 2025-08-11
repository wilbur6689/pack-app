import 'package:hive_flutter/hive_flutter.dart';
import '../models/category.dart';
import '../models/item.dart';
import '../models/family_member.dart';
import '../models/user_list_item.dart';
import '../models/saved_list.dart';

class HiveHelper {
  static final HiveHelper _instance = HiveHelper._internal();
  factory HiveHelper() => _instance;
  HiveHelper._internal();

  // Box names
  static const String categoriesBox = 'categories';
  static const String itemsBox = 'items';
  static const String familyMembersBox = 'family_members';
  static const String userListItemsBox = 'user_list_items';
  static const String savedListsBox = 'saved_lists';

  // Initialize Hive and register adapters
  static Future<void> init() async {
    await Hive.initFlutter();
    
    // Register all adapters
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(CategoryAdapter());
    }
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(ItemAdapter());
    }
    if (!Hive.isAdapterRegistered(2)) {
      Hive.registerAdapter(FamilyMemberAdapter());
    }
    if (!Hive.isAdapterRegistered(3)) {
      Hive.registerAdapter(UserListItemAdapter());
    }
    if (!Hive.isAdapterRegistered(4)) {
      Hive.registerAdapter(SavedListAdapter());
    }

    // Open all boxes
    await Hive.openBox<Category>(categoriesBox);
    await Hive.openBox<Item>(itemsBox);
    await Hive.openBox<FamilyMember>(familyMembersBox);
    await Hive.openBox<UserListItem>(userListItemsBox);
    await Hive.openBox<SavedList>(savedListsBox);
  }

  // Category operations
  Future<void> insertCategory(Category category) async {
    final box = Hive.box<Category>(categoriesBox);
    await box.add(category);
  }

  Future<List<Category>> getAllCategories() async {
    final box = Hive.box<Category>(categoriesBox);
    final categories = box.values.toList();
    categories.sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
    return categories;
  }

  // Item operations
  Future<void> insertItem(Item item) async {
    final box = Hive.box<Item>(itemsBox);
    await box.add(item);
  }

  Future<List<Item>> getItemsByCategory(String categoryName) async {
    final box = Hive.box<Item>(itemsBox);
    return box.values.where((item) => item.categoryName == categoryName).toList();
  }

  Future<List<Item>> getAllItems() async {
    final box = Hive.box<Item>(itemsBox);
    return box.values.toList();
  }

  // Family member operations
  Future<void> insertFamilyMember(FamilyMember member) async {
    final box = Hive.box<FamilyMember>(familyMembersBox);
    await box.add(member);
  }

  Future<List<FamilyMember>> getAllFamilyMembers() async {
    final box = Hive.box<FamilyMember>(familyMembersBox);
    final members = box.values.toList();
    members.sort((a, b) => a.createdAt.compareTo(b.createdAt));
    return members;
  }

  // User list operations
  Future<void> createUserList(String familyMemberName) async {
    final items = await getAllItems();
    final userListBox = Hive.box<UserListItem>(userListItemsBox);
    
    // Remove existing items for this family member (reset list)
    final existingItems = userListBox.values
        .where((item) => item.familyMemberName == familyMemberName)
        .toList();
    
    for (final item in existingItems) {
      await item.delete();
    }
    
    // Create new user list items
    for (final item in items) {
      final userListItem = UserListItem(
        familyMemberName: familyMemberName,
        itemName: item.name,
        categoryName: item.categoryName,
        customQuantity: item.quantity,
      );
      await userListBox.add(userListItem);
    }
  }

  Future<List<UserListItem>> getUserListItems(String familyMemberName) async {
    final box = Hive.box<UserListItem>(userListItemsBox);
    final items = box.values
        .where((item) => item.familyMemberName == familyMemberName && !item.isHidden)
        .toList();
    
    // Sort by category, then by item name
    items.sort((a, b) {
      final categoryCompare = a.categoryName.compareTo(b.categoryName);
      if (categoryCompare != 0) return categoryCompare;
      return a.itemName.compareTo(b.itemName);
    });
    
    return items;
  }

  Future<List<UserListItem>> getUnpackedItems(String familyMemberName) async {
    final box = Hive.box<UserListItem>(userListItemsBox);
    final items = box.values
        .where((item) => 
            item.familyMemberName == familyMemberName && 
            !item.isPacked && 
            !item.isHidden)
        .toList();
    
    // Sort by category, then by item name
    items.sort((a, b) {
      final categoryCompare = a.categoryName.compareTo(b.categoryName);
      if (categoryCompare != 0) return categoryCompare;
      return a.itemName.compareTo(b.itemName);
    });
    
    return items;
  }

  Future<void> toggleItemPacked(UserListItem item) async {
    item.isPacked = !item.isPacked;
    item.packedAt = item.isPacked ? DateTime.now() : null;
    await item.save();
  }

  Future<void> toggleItemVisibility(UserListItem item) async {
    item.isHidden = !item.isHidden;
    await item.save();
  }

  Future<void> updateItemQuantity(UserListItem item, int quantity) async {
    item.customQuantity = quantity;
    await item.save();
  }

  // Saved list operations
  Future<void> saveListSnapshot(String familyMemberName, String? notes) async {
    final userListItems = await getUserListItems(familyMemberName);
    final packedItems = userListItems
        .where((item) => item.isPacked)
        .map((item) => item.itemName)
        .toList();
    
    final savedList = SavedList(
      familyMemberName: familyMemberName,
      savedAt: DateTime.now(),
      notes: notes,
      packedItems: packedItems,
    );
    
    final box = Hive.box<SavedList>(savedListsBox);
    await box.add(savedList);
  }

  Future<List<SavedList>> getSavedLists() async {
    final box = Hive.box<SavedList>(savedListsBox);
    final lists = box.values.toList();
    lists.sort((a, b) => b.savedAt.compareTo(a.savedAt)); // Most recent first
    return lists;
  }

  // Utility methods
  Future<void> clearAllData() async {
    await Hive.box<Category>(categoriesBox).clear();
    await Hive.box<Item>(itemsBox).clear();
    await Hive.box<FamilyMember>(familyMembersBox).clear();
    await Hive.box<UserListItem>(userListItemsBox).clear();
    await Hive.box<SavedList>(savedListsBox).clear();
  }

  Future<void> close() async {
    await Hive.close();
  }
}