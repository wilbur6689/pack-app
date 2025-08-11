import '../models/category.dart';
import '../models/item.dart';
import 'hive_helper.dart';

class SeedData {
  static const List<Map<String, dynamic>> categories = [
    {'name': 'Clothes', 'icon': '👔', 'sort_order': 1},
    {'name': 'Toiletries', 'icon': '🧴', 'sort_order': 2},
    {'name': 'C-PAP Equipment', 'icon': '😴', 'sort_order': 3},
    {'name': 'Electrical Supplies', 'icon': '🔌', 'sort_order': 4},
    {'name': 'Laptop & Supplies', 'icon': '💻', 'sort_order': 5},
    {'name': 'Medications', 'icon': '💊', 'sort_order': 6},
    {'name': 'International Travel Essentials', 'icon': '✈️', 'sort_order': 7},
  ];

  static const List<Map<String, dynamic>> items = [
    // Clothes
    {'category': 'Clothes', 'name': 'Lightweight t-shirts or polos (moisture-wicking)', 'quantity': 7, 'essential': true},
    {'category': 'Clothes', 'name': 'Lightweight shorts', 'quantity': 3, 'essential': true},
    {'category': 'Clothes', 'name': 'Lightweight long pants (breathable cotton/linen)', 'quantity': 3, 'essential': true},
    {'category': 'Clothes', 'name': 'Casual button-down shirts', 'quantity': 2, 'essential': false},
    {'category': 'Clothes', 'name': 'Light jacket or hoodie', 'quantity': 1, 'essential': false},
    {'category': 'Clothes', 'name': 'Lightweight rain jacket or compact travel poncho', 'quantity': 1, 'essential': false},
    {'category': 'Clothes', 'name': 'Swimwear', 'quantity': 2, 'essential': true},
    {'category': 'Clothes', 'name': 'Undergarments (full trip supply)', 'quantity': 16, 'essential': true},
    {'category': 'Clothes', 'name': 'Socks (light, breathable)', 'quantity': 10, 'essential': true},
    {'category': 'Clothes', 'name': 'Sun hat or cap', 'quantity': 1, 'essential': true},
    {'category': 'Clothes', 'name': 'Sunglasses with UV protection', 'quantity': 1, 'essential': true},
    {'category': 'Clothes', 'name': 'Comfortable walking shoes/sneakers', 'quantity': 1, 'essential': true},
    {'category': 'Clothes', 'name': 'Sandals or water shoes', 'quantity': 1, 'essential': true},
    {'category': 'Clothes', 'name': 'Sleepwear', 'quantity': 2, 'essential': true},

    // Toiletries
    {'category': 'Toiletries', 'name': 'Toothbrush', 'quantity': 1, 'essential': true},
    {'category': 'Toiletries', 'name': 'Toothpaste', 'quantity': 1, 'essential': true},
    {'category': 'Toiletries', 'name': 'Floss', 'quantity': 1, 'essential': true},
    {'category': 'Toiletries', 'name': 'Deodorant', 'quantity': 1, 'essential': true},
    {'category': 'Toiletries', 'name': 'Shampoo & conditioner (travel bottles)', 'quantity': 1, 'essential': true},
    {'category': 'Toiletries', 'name': 'Body wash or soap', 'quantity': 1, 'essential': true},
    {'category': 'Toiletries', 'name': 'Razor & shaving cream/gel', 'quantity': 1, 'essential': true},
    {'category': 'Toiletries', 'name': 'Nail clippers & small file', 'quantity': 1, 'essential': false},
    {'category': 'Toiletries', 'name': 'Hairbrush/comb', 'quantity': 1, 'essential': true},
    {'category': 'Toiletries', 'name': 'Sunscreen (reef-safe)', 'quantity': 1, 'essential': true},
    {'category': 'Toiletries', 'name': 'Insect repellent (DEET or picaridin)', 'quantity': 1, 'essential': true},
    {'category': 'Toiletries', 'name': 'Travel-size hand sanitizer', 'quantity': 1, 'essential': true},
    {'category': 'Toiletries', 'name': 'Travel tissues & wet wipes', 'quantity': 1, 'essential': false},
    {'category': 'Toiletries', 'name': 'Lip balm with SPF', 'quantity': 1, 'essential': false},
    {'category': 'Toiletries', 'name': 'Small first aid kit', 'quantity': 1, 'essential': true},

    // C-PAP Equipment
    {'category': 'C-PAP Equipment', 'name': 'C-PAP machine', 'quantity': 1, 'essential': true},
    {'category': 'C-PAP Equipment', 'name': 'Mask & tubing', 'quantity': 1, 'essential': true},
    {'category': 'C-PAP Equipment', 'name': 'Power supply/cord', 'quantity': 1, 'essential': true},
    {'category': 'C-PAP Equipment', 'name': 'Extension cord', 'quantity': 1, 'essential': false},
    {'category': 'C-PAP Equipment', 'name': 'Distilled water', 'quantity': 1, 'essential': false},
    {'category': 'C-PAP Equipment', 'name': 'Backup filters', 'quantity': 2, 'essential': false},
    {'category': 'C-PAP Equipment', 'name': 'Travel case', 'quantity': 1, 'essential': true},

    // Electrical Supplies
    {'category': 'Electrical Supplies', 'name': 'Universal travel adapter (Type A/B/C, 220V)', 'quantity': 1, 'essential': true},
    {'category': 'Electrical Supplies', 'name': 'Power strip with surge protection', 'quantity': 1, 'essential': true},
    {'category': 'Electrical Supplies', 'name': 'Extension cord (grounded)', 'quantity': 1, 'essential': false},
    {'category': 'Electrical Supplies', 'name': 'Phone charger + extra cable', 'quantity': 1, 'essential': true},
    {'category': 'Electrical Supplies', 'name': 'Laptop charger', 'quantity': 1, 'essential': true},
    {'category': 'Electrical Supplies', 'name': 'Portable power bank', 'quantity': 1, 'essential': true},
    {'category': 'Electrical Supplies', 'name': 'Headphones/earbuds', 'quantity': 1, 'essential': false},
    {'category': 'Electrical Supplies', 'name': 'Waterproof phone pouch', 'quantity': 1, 'essential': false},

    // Laptop & Supplies
    {'category': 'Laptop & Supplies', 'name': 'Laptop', 'quantity': 1, 'essential': true},
    {'category': 'Laptop & Supplies', 'name': 'Laptop charger', 'quantity': 1, 'essential': true},
    {'category': 'Laptop & Supplies', 'name': 'Mouse & mousepad', 'quantity': 1, 'essential': false},
    {'category': 'Laptop & Supplies', 'name': 'External hard drive or SSD (for backups)', 'quantity': 1, 'essential': false},
    {'category': 'Laptop & Supplies', 'name': 'USB thumb drive', 'quantity': 1, 'essential': false},
    {'category': 'Laptop & Supplies', 'name': 'Laptop sleeve or backpack with padded compartment', 'quantity': 1, 'essential': true},
    {'category': 'Laptop & Supplies', 'name': 'Screen cleaning cloth/wipes', 'quantity': 1, 'essential': false},

    // Medications
    {'category': 'Medications', 'name': 'Daily prescription medications (full supply + 3 days extra)', 'quantity': 1, 'essential': true},
    {'category': 'Medications', 'name': 'Over-the-counter pain reliever', 'quantity': 1, 'essential': true},
    {'category': 'Medications', 'name': 'Antihistamines (for allergies)', 'quantity': 1, 'essential': false},
    {'category': 'Medications', 'name': 'Anti-diarrheal (loperamide)', 'quantity': 1, 'essential': true},
    {'category': 'Medications', 'name': 'Rehydration salts or electrolyte packets', 'quantity': 1, 'essential': true},
    {'category': 'Medications', 'name': 'Motion sickness tablets', 'quantity': 1, 'essential': false},
    {'category': 'Medications', 'name': 'Vitamins or supplements', 'quantity': 1, 'essential': false},
    {'category': 'Medications', 'name': 'Medical instructions/documents', 'quantity': 1, 'essential': false},

    // International Travel Essentials
    {'category': 'International Travel Essentials', 'name': 'Passport (valid 6+ months)', 'quantity': 1, 'essential': true},
    {'category': 'International Travel Essentials', 'name': 'Printed & digital copies of passport', 'quantity': 1, 'essential': true},
    {'category': 'International Travel Essentials', 'name': 'Visa (if required)', 'quantity': 1, 'essential': false},
    {'category': 'International Travel Essentials', 'name': 'Return flight ticket confirmation', 'quantity': 1, 'essential': true},
    {'category': 'International Travel Essentials', 'name': 'Travel insurance documents', 'quantity': 1, 'essential': true},
    {'category': 'International Travel Essentials', 'name': 'Hotel/accommodation confirmations', 'quantity': 1, 'essential': true},
    {'category': 'International Travel Essentials', 'name': 'Local currency (Philippine pesos) & cards', 'quantity': 1, 'essential': true},
    {'category': 'International Travel Essentials', 'name': 'Emergency contact list (digital and printed)', 'quantity': 1, 'essential': true},
    {'category': 'International Travel Essentials', 'name': 'Copy of prescriptions for medications', 'quantity': 1, 'essential': true},
    {'category': 'International Travel Essentials', 'name': 'Pen for customs/immigration forms', 'quantity': 1, 'essential': true},
    {'category': 'International Travel Essentials', 'name': 'Itinerary with addresses & phone numbers', 'quantity': 1, 'essential': true},
    {'category': 'International Travel Essentials', 'name': 'Luggage locks (TSA-approved)', 'quantity': 2, 'essential': false},
  ];

  static Future<void> insertAllData() async {
    final hiveHelper = HiveHelper();
    
    // Insert categories first
    for (final categoryData in categories) {
      final category = Category(
        name: categoryData['name'],
        icon: categoryData['icon'],
        sortOrder: categoryData['sort_order'],
      );
      await hiveHelper.insertCategory(category);
    }

    // Insert items
    for (final itemData in items) {
      final item = Item(
        categoryName: itemData['category'],
        name: itemData['name'],
        quantity: itemData['quantity'],
        isEssential: itemData['essential'],
      );
      await hiveHelper.insertItem(item);
    }
  }
}