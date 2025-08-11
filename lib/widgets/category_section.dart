import 'package:flutter/material.dart';
import '../models/user_list_item.dart';
import '../utils/constants.dart';
import 'checklist_item_tile.dart';

class CategorySection extends StatefulWidget {
  final String categoryName;
  final String? categoryIcon;
  final List<UserListItem> items;
  final Function(UserListItem) onItemTap;
  final Function(UserListItem) onItemLongPress;
  final bool initiallyExpanded;

  const CategorySection({
    super.key,
    required this.categoryName,
    this.categoryIcon,
    required this.items,
    required this.onItemTap,
    required this.onItemLongPress,
    this.initiallyExpanded = true,
  });

  @override
  State<CategorySection> createState() => _CategorySectionState();
}

class _CategorySectionState extends State<CategorySection> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _expandAnimation;
  bool _isExpanded = true;

  @override
  void initState() {
    super.initState();
    _isExpanded = widget.initiallyExpanded;
    _animationController = AnimationController(
      duration: AppConstants.normalAnimation,
      vsync: this,
    );
    _expandAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );
    
    if (_isExpanded) {
      _animationController.value = 1.0;
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _toggleExpansion() {
    setState(() {
      _isExpanded = !_isExpanded;
      if (_isExpanded) {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final visibleItems = widget.items.where((item) => !item.isHidden).toList();
    final packedCount = visibleItems.where((item) => item.isPacked).length;
    final totalCount = visibleItems.length;
    final progress = totalCount > 0 ? packedCount / totalCount : 0.0;
    
    if (visibleItems.isEmpty) {
      return const SizedBox.shrink();
    }

    return Card(
      margin: const EdgeInsets.only(bottom: AppConstants.defaultPadding),
      child: Column(
        children: [
          _buildHeader(context, packedCount, totalCount, progress),
          SizeTransition(
            sizeFactor: _expandAnimation,
            child: _buildItemsList(),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context, int packedCount, int totalCount, double progress) {
    return InkWell(
      onTap: _toggleExpansion,
      borderRadius: const BorderRadius.vertical(
        top: Radius.circular(AppConstants.borderRadius),
      ),
      child: Container(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        child: Row(
          children: [
            // Category icon and name
            Expanded(
              child: Row(
                children: [
                  if (widget.categoryIcon != null) ...[
                    Text(
                      widget.categoryIcon!,
                      style: const TextStyle(fontSize: 24),
                    ),
                    const SizedBox(width: AppConstants.smallPadding),
                  ],
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.categoryName,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '$packedCount of $totalCount ${AppStrings.itemsPacked}',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: progress == 1.0 
                                ? AppConstants.packedColor 
                                : Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            // Progress indicator
            SizedBox(
              width: 60,
              child: Column(
                children: [
                  CircularProgressIndicator(
                    value: progress,
                    backgroundColor: Colors.grey[300],
                    valueColor: AlwaysStoppedAnimation<Color>(
                      progress == 1.0 ? AppConstants.packedColor : AppConstants.primaryColor,
                    ),
                    strokeWidth: 3,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${(progress * 100).toInt()}%',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: progress == 1.0 ? AppConstants.packedColor : null,
                    ),
                  ),
                ],
              ),
            ),
            
            // Expand/collapse icon
            const SizedBox(width: AppConstants.smallPadding),
            AnimatedRotation(
              turns: _isExpanded ? 0.5 : 0.0,
              duration: AppConstants.normalAnimation,
              child: const Icon(Icons.expand_more),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildItemsList() {
    final visibleItems = widget.items.where((item) => !item.isHidden).toList();
    
    // Sort items: unpacked first, then packed
    visibleItems.sort((a, b) {
      if (a.isPacked == b.isPacked) {
        return a.itemName.compareTo(b.itemName);
      }
      return a.isPacked ? 1 : -1;
    });

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: visibleItems.length,
      separatorBuilder: (context, index) => Divider(
        height: 1,
        color: Colors.grey[300],
        indent: AppConstants.defaultPadding,
        endIndent: AppConstants.defaultPadding,
      ),
      itemBuilder: (context, index) {
        final item = visibleItems[index];
        return ChecklistItemTile(
          item: item,
          onTap: () => widget.onItemTap(item),
          onLongPress: () => widget.onItemLongPress(item),
          showCategory: false,
        );
      },
    );
  }
}

class CompactCategorySection extends StatelessWidget {
  final String categoryName;
  final String? categoryIcon;
  final List<UserListItem> items;
  final Function(UserListItem) onItemTap;

  const CompactCategorySection({
    super.key,
    required this.categoryName,
    this.categoryIcon,
    required this.items,
    required this.onItemTap,
  });

  @override
  Widget build(BuildContext context) {
    final visibleItems = items.where((item) => !item.isHidden).toList();
    
    if (visibleItems.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      margin: const EdgeInsets.only(bottom: AppConstants.defaultPadding),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.defaultPadding,
              vertical: AppConstants.smallPadding,
            ),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(AppConstants.borderRadius),
              ),
            ),
            child: Row(
              children: [
                if (categoryIcon != null) ...[
                  Text(categoryIcon!, style: const TextStyle(fontSize: 16)),
                  const SizedBox(width: AppConstants.smallPadding),
                ],
                Text(
                  categoryName,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          
          // Items
          ...visibleItems.map((item) => CompactChecklistItemTile(
            item: item,
            onTap: () => onItemTap(item),
          )),
        ],
      ),
    );
  }
}

class CategorySummaryCard extends StatelessWidget {
  final String categoryName;
  final String? categoryIcon;
  final List<UserListItem> items;
  final VoidCallback? onTap;

  const CategorySummaryCard({
    super.key,
    required this.categoryName,
    this.categoryIcon,
    required this.items,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final visibleItems = items.where((item) => !item.isHidden).toList();
    final packedItems = visibleItems.where((item) => item.isPacked).toList();
    final progress = visibleItems.isNotEmpty 
        ? packedItems.length / visibleItems.length 
        : 0.0;

    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.defaultPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  if (categoryIcon != null) ...[
                    Text(
                      categoryIcon!,
                      style: const TextStyle(fontSize: 24),
                    ),
                    const SizedBox(width: AppConstants.smallPadding),
                  ],
                  Expanded(
                    child: Text(
                      categoryName,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  if (progress == 1.0)
                    const Icon(
                      Icons.check_circle,
                      color: AppConstants.packedColor,
                    ),
                ],
              ),
              const SizedBox(height: AppConstants.defaultPadding),
              LinearProgressIndicator(
                value: progress,
                backgroundColor: Colors.grey[300],
                valueColor: AlwaysStoppedAnimation<Color>(
                  progress == 1.0 ? AppConstants.packedColor : AppConstants.primaryColor,
                ),
              ),
              const SizedBox(height: AppConstants.smallPadding),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${packedItems.length} of ${visibleItems.length}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  Text(
                    '${(progress * 100).toInt()}%',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: progress == 1.0 ? AppConstants.packedColor : null,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}