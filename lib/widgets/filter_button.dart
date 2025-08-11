import 'package:flutter/material.dart';
import '../utils/constants.dart';

class FilterButton extends StatelessWidget {
  final bool isFiltered;
  final VoidCallback onPressed;
  final String? tooltip;

  const FilterButton({
    super.key,
    required this.isFiltered,
    required this.onPressed,
    this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: AppConstants.quickAnimation,
      child: IconButton(
        onPressed: onPressed,
        tooltip: tooltip ?? (isFiltered ? AppStrings.showAll : AppStrings.showUnpacked),
        icon: AnimatedSwitcher(
          duration: AppConstants.quickAnimation,
          child: Icon(
            isFiltered ? Icons.filter_alt : Icons.filter_alt_off,
            key: ValueKey(isFiltered),
            color: isFiltered ? AppConstants.primaryColor : Colors.grey[600],
          ),
        ),
      ),
    );
  }
}

class CustomFilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onPressed;
  final IconData? icon;

  const CustomFilterChip({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onPressed,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: AppConstants.quickAnimation,
      child: FilterChip(
        label: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(
                icon,
                size: 16,
                color: isSelected ? Colors.white : AppConstants.primaryColor,
              ),
              const SizedBox(width: 4),
            ],
            Text(label),
          ],
        ),
        selected: isSelected,
        onSelected: (_) => onPressed(),
        backgroundColor: Colors.grey[200],
        selectedColor: AppConstants.primaryColor,
        labelStyle: TextStyle(
          color: isSelected ? Colors.white : AppConstants.primaryColor,
          fontWeight: FontWeight.w500,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(
            color: isSelected ? AppConstants.primaryColor : Colors.grey[400]!,
          ),
        ),
      ),
    );
  }
}

class FilterDropdown extends StatelessWidget {
  final String currentFilter;
  final List<FilterOption> options;
  final Function(String) onChanged;

  const FilterDropdown({
    super.key,
    required this.currentFilter,
    required this.options,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[400]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: currentFilter,
          icon: const Icon(Icons.arrow_drop_down),
          items: options.map((option) {
            return DropdownMenuItem<String>(
              value: option.value,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (option.icon != null) ...[
                    Icon(
                      option.icon,
                      size: 16,
                      color: AppConstants.primaryColor,
                    ),
                    const SizedBox(width: 8),
                  ],
                  Text(option.label),
                  if (option.count != null) ...[
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        option.count.toString(),
                        style: const TextStyle(fontSize: 12),
                      ),
                    ),
                  ],
                ],
              ),
            );
          }).toList(),
          onChanged: (value) {
            if (value != null) {
              onChanged(value);
            }
          },
        ),
      ),
    );
  }
}

class FilterOption {
  final String value;
  final String label;
  final IconData? icon;
  final int? count;

  const FilterOption({
    required this.value,
    required this.label,
    this.icon,
    this.count,
  });
}

class MultiFilterBar extends StatelessWidget {
  final List<FilterButtonData> filters;
  final Function(String, bool) onFilterChanged;

  const MultiFilterBar({
    super.key,
    required this.filters,
    required this.onFilterChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.defaultPadding,
        vertical: AppConstants.smallPadding,
      ),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: filters.length,
        separatorBuilder: (context, index) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final filter = filters[index];
          return CustomFilterChip(
            label: filter.label,
            icon: filter.icon,
            isSelected: filter.isActive,
            onPressed: () => onFilterChanged(filter.key, !filter.isActive),
          );
        },
      ),
    );
  }
}

class FilterButtonData {
  final String key;
  final String label;
  final IconData? icon;
  final bool isActive;
  final int? count;

  const FilterButtonData({
    required this.key,
    required this.label,
    this.icon,
    required this.isActive,
    this.count,
  });

  FilterButtonData copyWith({
    String? key,
    String? label,
    IconData? icon,
    bool? isActive,
    int? count,
  }) {
    return FilterButtonData(
      key: key ?? this.key,
      label: label ?? this.label,
      icon: icon ?? this.icon,
      isActive: isActive ?? this.isActive,
      count: count ?? this.count,
    );
  }
}

class SortButton extends StatelessWidget {
  final String currentSort;
  final List<SortOption> options;
  final Function(String) onChanged;

  const SortButton({
    super.key,
    required this.currentSort,
    required this.options,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final currentOption = options.firstWhere(
      (option) => option.value == currentSort,
      orElse: () => options.first,
    );

    return PopupMenuButton<String>(
      onSelected: onChanged,
      tooltip: 'Sort by',
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              currentOption.icon ?? Icons.sort,
              size: 20,
              color: AppConstants.primaryColor,
            ),
            const SizedBox(width: 4),
            Text(
              currentOption.label,
              style: const TextStyle(
                color: AppConstants.primaryColor,
                fontWeight: FontWeight.w500,
              ),
            ),
            const Icon(
              Icons.arrow_drop_down,
              size: 16,
              color: AppConstants.primaryColor,
            ),
          ],
        ),
      ),
      itemBuilder: (BuildContext context) {
        return options.map((option) {
          return PopupMenuItem<String>(
            value: option.value,
            child: Row(
              children: [
                Icon(
                  option.icon ?? Icons.sort,
                  size: 16,
                  color: option.value == currentSort 
                      ? AppConstants.primaryColor 
                      : Colors.grey[600],
                ),
                const SizedBox(width: 8),
                Text(
                  option.label,
                  style: TextStyle(
                    color: option.value == currentSort 
                        ? AppConstants.primaryColor 
                        : null,
                    fontWeight: option.value == currentSort 
                        ? FontWeight.bold 
                        : FontWeight.normal,
                  ),
                ),
                if (option.value == currentSort)
                  const Expanded(
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Icon(
                        Icons.check,
                        size: 16,
                        color: AppConstants.primaryColor,
                      ),
                    ),
                  ),
              ],
            ),
          );
        }).toList();
      },
    );
  }
}

class SortOption {
  final String value;
  final String label;
  final IconData? icon;

  const SortOption({
    required this.value,
    required this.label,
    this.icon,
  });
}