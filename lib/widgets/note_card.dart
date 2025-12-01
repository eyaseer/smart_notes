import 'package:flutter/material.dart';
import '../models/note_model.dart';
import '../utils/styles.dart';
import '../utils/colors.dart';
import '../utils/helpers.dart';

/// Reusable note card widget
class NoteCard extends StatelessWidget {
  final Note note;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;
  final VoidCallback? onDelete;
  final VoidCallback? onPin;
  final bool showMenu;

  const NoteCard({
    Key? key,
    required this.note,
    required this.onTap,
    this.onLongPress,
    this.onDelete,
    this.onPin,
    this.showMenu = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardColor = isDark ? AppColors.darkCard : AppColors.lightCard;
    final textColor = isDark ? AppColors.darkText : AppColors.lightText;
    final subtextColor = isDark ? AppColors.darkSubtext : AppColors.lightSubtext;

    return GestureDetector(
      onTap: onTap,
      onLongPress: onLongPress,
      child: Card(
        margin: EdgeInsets.symmetric(
          horizontal: AppStyles.paddingMedium,
          vertical: AppStyles.paddingSmall,
        ),
        color: cardColor,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppStyles.radiusLarge),
        ),
        child: Padding(
          padding: EdgeInsets.all(AppStyles.paddingMedium),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with title and menu
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title
                        Text(
                          note.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: textColor,
                          ),
                        ),
                        SizedBox(height: 4),
                        // Date
                        Text(
                          HelperFunctions.getRelativeTime(note.updatedAt),
                          style: TextStyle(
                            fontSize: 12,
                            color: subtextColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Pin and Menu buttons
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (note.isPinned)
                        Icon(
                          Icons.push_pin,
                          color: isDark
                              ? AppColors.darkPrimary
                              : AppColors.lightPrimary,
                          size: 16,
                        ),
                      if (showMenu)
                        PopupMenuButton<String>(
                          onSelected: (value) {
                            if (value == 'delete' && onDelete != null) {
                              onDelete!();
                            } else if (value == 'pin' && onPin != null) {
                              onPin!();
                            }
                          },
                          itemBuilder: (BuildContext context) => [
                            PopupMenuItem(
                              value: 'pin',
                              child: Row(
                                children: [
                                  Icon(
                                    note.isPinned
                                        ? Icons.push_pin_outlined
                                        : Icons.push_pin,
                                    size: 18,
                                  ),
                                  SizedBox(width: 12),
                                  Text(note.isPinned ? 'Unpin' : 'Pin'),
                                ],
                              ),
                            ),
                            PopupMenuItem(
                              value: 'delete',
                              child: Row(
                                children: [
                                  Icon(Icons.delete_outline, size: 18),
                                  SizedBox(width: 12),
                                  Text('Delete'),
                                ],
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: AppStyles.paddingMedium),
              // Content preview
              Text(
                HelperFunctions.getPreview(note.content, length: 150),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 14,
                  color: subtextColor,
                  height: 1.5,
                ),
              ),
              // Tags and attachments
              if (note.tags.isNotEmpty || note.attachments.isNotEmpty)
                Padding(
                  padding: EdgeInsets.only(top: AppStyles.paddingSmall),
                  child: Wrap(
                    spacing: 8,
                    children: [
                      ...note.tags
                          .map(
                            (tag) => Chip(
                              label: Text(
                                tag,
                                style: TextStyle(
                                  fontSize: 11,
                                  color: isDark
                                      ? AppColors.darkBackground
                                      : AppColors.lightBackground,
                                ),
                              ),
                              backgroundColor: isDark
                                  ? AppColors.darkPrimary
                                  : AppColors.lightPrimary,
                              labelPadding:
                                  EdgeInsets.symmetric(horizontal: 6),
                              materialTapTargetSize:
                                  MaterialTapTargetSize.shrinkWrap,
                            ),
                          )
                          .toList(),
                      if (note.attachments.isNotEmpty)
                        Chip(
                          label: Text(
                            '${note.attachments.length} attachment${note.attachments.length > 1 ? 's' : ''}',
                            style: TextStyle(
                              fontSize: 11,
                              color: isDark
                                  ? AppColors.darkBackground
                                  : AppColors.lightBackground,
                            ),
                          ),
                          backgroundColor: AppColors.info,
                          icon: Icon(
                            Icons.attachment,
                            size: 12,
                            color: isDark
                                ? AppColors.darkBackground
                                : AppColors.lightBackground,
                          ),
                          labelPadding:
                              EdgeInsets.symmetric(horizontal: 4),
                          materialTapTargetSize:
                              MaterialTapTargetSize.shrinkWrap,
                        ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
