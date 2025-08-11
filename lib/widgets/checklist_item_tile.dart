import 'package:flutter/material.dart';
import '../models/user_list_item.dart';
import '../utils/constants.dart';

class ChecklistItemTile extends StatelessWidget {
  final UserListItem item;
  final VoidCallback onTap;
  final VoidCallback onLongPress;
  final bool showCategory;

  const ChecklistItemTile({
    super.key,
    required this.item,
    required this.onTap,
    required this.onLongPress,
    this.showCategory = false,
  });

  @override
  Widget build(BuildContext context) {
    final quantity = item.customQuantity ?? 1;
    final isEssential = false; // Would need to join with items table to get this
    
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: AppConstants.smallPadding,
        vertical: 2,
      ),
      elevation: item.isPacked ? 1 : 2,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppConstants.defaultPadding,
          vertical: AppConstants.smallPadding,
        ),
        leading: _buildLeadingIcon(),
        title: _buildTitle(context),
        subtitle: _buildSubtitle(context),
        trailing: _buildTrailing(),
        tileColor: item.isPacked 
            ? AppConstants.packedColor.withOpacity(0.1)
            : null,
        onTap: onTap, // Enable tap-to-toggle
        onLongPress: onLongPress,
      ),
    );
  }

  Widget _buildLeadingIcon() {
    return AnimatedSwitcher(
      duration: AppConstants.quickAnimation,
      child: Icon(
        item.isPacked ? Icons.check_circle : Icons.radio_button_unchecked,
        key: ValueKey(item.isPacked),
        color: item.isPacked 
            ? AppConstants.packedColor
            : Colors.grey[600],
        size: 28,
      ),
    );
  }

  Widget _buildTitle(BuildContext context) {
    final quantity = item.customQuantity ?? 1;
    
    return AnimatedDefaultTextStyle(
      duration: AppConstants.quickAnimation,
      style: Theme.of(context).textTheme.bodyLarge!.copyWith(
        decoration: item.isPacked ? TextDecoration.lineThrough : null,
        color: item.isPacked 
            ? Colors.grey[600]
            : Theme.of(context).textTheme.bodyLarge?.color,
        fontWeight: FontWeight.w500,
      ),
      child: Row(
        children: [
          Expanded(child: Text(item.itemName)),
          if (quantity > 1)
            Container(
              margin: const EdgeInsets.only(left: AppConstants.smallPadding),
              padding: const EdgeInsets.symmetric(
                horizontal: 6,
                vertical: 2,
              ),
              decoration: BoxDecoration(
                color: AppConstants.primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppConstants.primaryColor.withOpacity(0.3),
                ),
              ),
              child: Text(
                '${quantity}x',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppConstants.primaryColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSubtitle(BuildContext context) {
    final List<Widget> subtitleElements = [];

    if (showCategory) {
      subtitleElements.add(
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (AppConstants.categoryIcons.containsKey(item.categoryName))
              Text(
                AppConstants.categoryIcons[item.categoryName]!,
                style: const TextStyle(fontSize: 12),
              ),
            const SizedBox(width: 4),
            Text(
              item.categoryName,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      );
    }

    // Add packed date if item is packed
    if (item.isPacked && item.packedAt != null) {
      if (subtitleElements.isNotEmpty) {
        subtitleElements.add(const Text(' • '));
      }
      subtitleElements.add(
        Text(
          'Packed ${_getPackedDateString(item.packedAt!)}',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: AppConstants.packedColor,
            fontStyle: FontStyle.italic,
          ),
        ),
      );
    }

    if (subtitleElements.isEmpty) return const SizedBox.shrink();

    return Wrap(
      children: subtitleElements,
    );
  }

  Widget _buildTrailing() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Essential indicator
        // if (isEssential)
        //   Container(
        //     margin: const EdgeInsets.only(right: AppConstants.smallPadding),
        //     child: Icon(
        //       Icons.star,
        //       size: 16,
        //       color: AppConstants.essentialColor,
        //     ),
        //   ),
        
        // More options button
        Icon(
          Icons.more_vert,
          color: Colors.grey[600],
          size: 20,
        ),
      ],
    );
  }

  String _getPackedDateString(DateTime packedAt) {
    final now = DateTime.now();
    final difference = now.difference(packedAt);
    
    if (difference.inMinutes < 1) {
      return 'just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else if (difference.inDays == 1) {
      return 'yesterday';
    } else {
      return '${difference.inDays}d ago';
    }
  }
}

class CompactChecklistItemTile extends StatelessWidget {
  final UserListItem item;
  final VoidCallback onTap;
  final bool showCheckbox;

  const CompactChecklistItemTile({
    super.key,
    required this.item,
    required this.onTap,
    this.showCheckbox = true,
  });

  @override
  Widget build(BuildContext context) {
    final quantity = item.customQuantity ?? 1;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 1),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppConstants.defaultPadding,
            vertical: AppConstants.smallPadding,
          ),
          child: Row(
            children: [
              if (showCheckbox) ...[
                Icon(
                  item.isPacked ? Icons.check_box : Icons.check_box_outline_blank,
                  color: item.isPacked 
                      ? AppConstants.packedColor
                      : Colors.grey[600],
                  size: 20,
                ),
                const SizedBox(width: AppConstants.smallPadding),
              ],
              Expanded(
                child: Text(
                  item.itemName,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    decoration: item.isPacked ? TextDecoration.lineThrough : null,
                    color: item.isPacked 
                        ? Colors.grey[600]
                        : null,
                  ),
                ),
              ),
              if (quantity > 1)
                Text(
                  '${quantity}x',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppConstants.primaryColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class PackingProgressIndicator extends StatelessWidget {
  final List<UserListItem> items;

  const PackingProgressIndicator({
    super.key,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    final visibleItems = items.where((item) => !item.isHidden).toList();
    final packedItems = visibleItems.where((item) => item.isPacked).toList();
    final progress = visibleItems.isNotEmpty 
        ? packedItems.length / visibleItems.length 
        : 0.0;

    return Container(
      padding: const EdgeInsets.all(AppConstants.defaultPadding),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Progress',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              Text(
                '${packedItems.length} of ${visibleItems.length}',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppConstants.smallPadding),
          LinearProgressIndicator(
            value: progress,
            backgroundColor: Colors.grey[300],
            valueColor: AlwaysStoppedAnimation<Color>(
              progress == 1.0 ? AppConstants.packedColor : AppConstants.primaryColor,
            ),
          ),
          const SizedBox(height: AppConstants.smallPadding),
          Text(
            progress == 1.0 
                ? AppStrings.complete
                : '${(progress * 100).toInt()}% complete',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: progress == 1.0 ? AppConstants.packedColor : null,
              fontWeight: progress == 1.0 ? FontWeight.bold : null,
            ),
          ),
        ],
      ),
    );
  }
}