import 'package:flutter/material.dart';
import '../models/family_member.dart';
import '../utils/constants.dart';

class UserSelector extends StatelessWidget {
  final List<FamilyMember> members;
  final FamilyMember? selectedMember;
  final Function(FamilyMember?) onChanged;
  final String? hint;
  final bool showAddButton;
  final VoidCallback? onAddPressed;

  const UserSelector({
    super.key,
    required this.members,
    required this.selectedMember,
    required this.onChanged,
    this.hint,
    this.showAddButton = false,
    this.onAddPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[400]!),
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
      ),
      child: Row(
        children: [
          Expanded(
            child: DropdownButtonHideUnderline(
              child: DropdownButton<FamilyMember>(
                value: selectedMember,
                hint: Text(hint ?? 'Select family member'),
                isExpanded: true,
                items: members.map((member) {
                  return DropdownMenuItem<FamilyMember>(
                    value: member,
                    child: UserSelectorItem(member: member),
                  );
                }).toList(),
                onChanged: onChanged,
              ),
            ),
          ),
          if (showAddButton && onAddPressed != null) ...[
            const SizedBox(width: 8),
            IconButton(
              onPressed: onAddPressed,
              icon: const Icon(Icons.add),
              tooltip: AppStrings.addFamilyMember,
              constraints: const BoxConstraints(),
              padding: const EdgeInsets.all(4),
            ),
          ],
        ],
      ),
    );
  }
}

class UserSelectorItem extends StatelessWidget {
  final FamilyMember member;

  const UserSelectorItem({
    super.key,
    required this.member,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: member.color != null 
                ? Color(int.parse(member.color!.replaceFirst('#', '0xFF')))
                : AppConstants.primaryColor,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              member.name.isNotEmpty ? member.name[0].toUpperCase() : '?',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        const SizedBox(width: AppConstants.smallPadding),
        Expanded(
          child: Text(
            member.name,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
      ],
    );
  }
}

class UserCard extends StatelessWidget {
  final FamilyMember member;
  final VoidCallback? onTap;
  final Widget? trailing;
  final bool isSelected;

  const UserCard({
    super.key,
    required this.member,
    this.onTap,
    this.trailing,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: isSelected ? 4 : 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
        side: isSelected 
            ? BorderSide(color: AppConstants.primaryColor, width: 2)
            : BorderSide.none,
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.defaultPadding),
          child: Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: member.color != null 
                    ? Color(int.parse(member.color!.replaceFirst('#', '0xFF')))
                    : AppConstants.primaryColor,
                child: Text(
                  member.name.isNotEmpty ? member.name[0].toUpperCase() : '?',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: AppConstants.defaultPadding),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      member.name,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: isSelected ? AppConstants.primaryColor : null,
                      ),
                    ),
                    Text(
                      'Created ${_formatDate(member.createdAt)}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              if (trailing != null) ...[
                const SizedBox(width: AppConstants.smallPadding),
                trailing!,
              ],
            ],
          ),
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);
    
    if (difference.inDays == 0) {
      return 'today';
    } else if (difference.inDays == 1) {
      return 'yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }
}

class UserAvatarGrid extends StatelessWidget {
  final List<FamilyMember> members;
  final FamilyMember? selectedMember;
  final Function(FamilyMember) onMemberSelected;
  final bool allowMultipleSelection;
  final List<FamilyMember> selectedMembers;

  const UserAvatarGrid({
    super.key,
    required this.members,
    this.selectedMember,
    required this.onMemberSelected,
    this.allowMultipleSelection = false,
    this.selectedMembers = const [],
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppConstants.smallPadding,
      runSpacing: AppConstants.smallPadding,
      children: members.map((member) {
        final isSelected = allowMultipleSelection
            ? selectedMembers.contains(member)
            : selectedMember == member;

        return GestureDetector(
          onTap: () => onMemberSelected(member),
          child: AnimatedContainer(
            duration: AppConstants.quickAnimation,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: isSelected 
                  ? Border.all(color: AppConstants.primaryColor, width: 3)
                  : null,
            ),
            child: CircleAvatar(
              radius: isSelected ? 27 : 24,
              backgroundColor: member.color != null 
                  ? Color(int.parse(member.color!.replaceFirst('#', '0xFF')))
                  : AppConstants.primaryColor,
              child: Text(
                member.name.isNotEmpty ? member.name[0].toUpperCase() : '?',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: isSelected ? 18 : 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

class UserSelectorDialog extends StatefulWidget {
  final List<FamilyMember> members;
  final FamilyMember? selectedMember;
  final String title;

  const UserSelectorDialog({
    super.key,
    required this.members,
    this.selectedMember,
    this.title = 'Select Family Member',
  });

  @override
  State<UserSelectorDialog> createState() => _UserSelectorDialogState();
}

class _UserSelectorDialogState extends State<UserSelectorDialog> {
  FamilyMember? _selectedMember;

  @override
  void initState() {
    super.initState();
    _selectedMember = widget.selectedMember;
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      content: SizedBox(
        width: double.maxFinite,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (widget.members.isEmpty)
              const Text('No family members available.')
            else
              ListView.builder(
                shrinkWrap: true,
                itemCount: widget.members.length,
                itemBuilder: (context, index) {
                  final member = widget.members[index];
                  return RadioListTile<FamilyMember>(
                    value: member,
                    groupValue: _selectedMember,
                    onChanged: (value) {
                      setState(() {
                        _selectedMember = value;
                      });
                    },
                    title: UserSelectorItem(member: member),
                  );
                },
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text(AppStrings.cancel),
        ),
        ElevatedButton(
          onPressed: _selectedMember != null
              ? () => Navigator.of(context).pop(_selectedMember)
              : null,
          child: const Text(AppStrings.ok),
        ),
      ],
    );
  }
}

class QuickUserSwitcher extends StatelessWidget {
  final List<FamilyMember> members;
  final FamilyMember? currentMember;
  final Function(FamilyMember) onMemberChanged;

  const QuickUserSwitcher({
    super.key,
    required this.members,
    this.currentMember,
    required this.onMemberChanged,
  });

  @override
  Widget build(BuildContext context) {
    if (members.length <= 1) {
      return const SizedBox.shrink();
    }

    return Container(
      height: 60,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppConstants.defaultPadding),
        itemCount: members.length,
        separatorBuilder: (context, index) => const SizedBox(width: AppConstants.smallPadding),
        itemBuilder: (context, index) {
          final member = members[index];
          final isSelected = member == currentMember;

          return GestureDetector(
            onTap: () => onMemberChanged(member),
            child: AnimatedContainer(
              duration: AppConstants.quickAnimation,
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.defaultPadding,
                vertical: AppConstants.smallPadding,
              ),
              decoration: BoxDecoration(
                color: isSelected ? AppConstants.primaryColor : Colors.transparent,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isSelected ? AppConstants.primaryColor : Colors.grey[400]!,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      color: isSelected 
                          ? Colors.white
                          : (member.color != null 
                              ? Color(int.parse(member.color!.replaceFirst('#', '0xFF')))
                              : AppConstants.primaryColor),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        member.name.isNotEmpty ? member.name[0].toUpperCase() : '?',
                        style: TextStyle(
                          color: isSelected ? AppConstants.primaryColor : Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    member.name.length > 10 
                        ? '${member.name.substring(0, 10)}...'
                        : member.name,
                    style: TextStyle(
                      color: isSelected ? Colors.white : AppConstants.primaryColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}