import 'package:flutter/material.dart';
import '../models/note_model.dart';
import '../utils/styles.dart';
import '../utils/colors.dart';
import '../utils/helpers.dart';

/// View note details screen
class ViewNoteScreen extends StatelessWidget {
  final Note note;

  const ViewNoteScreen({Key? key, required this.note}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? AppColors.darkText : AppColors.lightText;
    final subtextColor = isDark ? AppColors.darkSubtext : AppColors.lightSubtext;

    return Scaffold(
      appBar: AppBar(
        title: Text('View Note'),
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.edit),
            onPressed: () => Navigator.pushNamed(
              context,
              '/edit_note',
              arguments: note,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppStyles.paddingMedium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Text(
              note.title,
              style: isDark
                  ? AppStyles.darkHeadingMedium
                  : AppStyles.lightHeadingMedium,
            ),
            SizedBox(height: AppStyles.paddingSmall),

            // Metadata
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Created: ${HelperFunctions.formatDateWithTime(note.createdAt)}',
                    style: TextStyle(fontSize: 12, color: subtextColor),
                  ),
                ),
                Icon(
                  note.isPinned ? Icons.push_pin : Icons.push_pin_outlined,
                  size: 16,
                  color: isDark
                      ? AppColors.darkSubtext
                      : AppColors.lightSubtext,
                ),
              ],
            ),
            Text(
              'Updated: ${HelperFunctions.formatDateWithTime(note.updatedAt)}',
              style: TextStyle(fontSize: 12, color: subtextColor),
            ),
            SizedBox(height: AppStyles.paddingLarge),

            // Content
            Text(
              'Content',
              style:
                  isDark ? AppStyles.darkBodyMedium : AppStyles.lightBodyMedium,
            ),
            SizedBox(height: AppStyles.paddingSmall),
            Container(
              padding: EdgeInsets.all(AppStyles.paddingMedium),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkCard : AppColors.lightCard,
                borderRadius: BorderRadius.circular(AppStyles.radiusLarge),
                border: Border.all(
                  color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                ),
              ),
              child: Text(
                note.content,
                style: TextStyle(
                  fontSize: 16,
                  color: textColor,
                  height: 1.6,
                ),
              ),
            ),
            SizedBox(height: AppStyles.paddingLarge),

            // Word count
            Text(
              'Word Count: ${HelperFunctions.countWords(note.content)}',
              style: TextStyle(fontSize: 12, color: subtextColor),
            ),
            SizedBox(height: AppStyles.paddingLarge),

            // Tags
            if (note.tags.isNotEmpty) ...[
              Text(
                'Tags',
                style: isDark
                    ? AppStyles.darkBodyMedium
                    : AppStyles.lightBodyMedium,
              ),
              SizedBox(height: AppStyles.paddingSmall),
              Wrap(
                spacing: AppStyles.paddingSmall,
                children: note.tags
                    .map((tag) => Chip(
                  label: Text(tag),
                  backgroundColor: isDark
                      ? AppColors.darkPrimary
                      : AppColors.lightPrimary,
                  labelStyle: TextStyle(
                    color: isDark
                        ? AppColors.darkBackground
                        : AppColors.lightBackground,
                  ),
                ))
                    .toList(),
              ),
              SizedBox(height: AppStyles.paddingLarge),
            ],

            // Attachments
            if (note.attachments.isNotEmpty) ...[
              Text(
                'Attachments',
                style: isDark
                    ? AppStyles.darkBodyMedium
                    : AppStyles.lightBodyMedium,
              ),
              SizedBox(height: AppStyles.paddingSmall),
              ...(note.attachments)
                  .map((attachment) => Padding(
                padding: EdgeInsets.only(bottom: AppStyles.paddingSmall),
                child: Row(
                  children: [
                    Icon(Icons.attachment, size: 20),
                    SizedBox(width: AppStyles.paddingMedium),
                    Expanded(
                      child: Text(
                        attachment.split('/').last,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Icon(Icons.chevron_right, size: 20),
                  ],
                ),
              ))
                  .toList(),
              SizedBox(height: AppStyles.paddingLarge),
            ],
          ],
        ),
      ),
    );
  }
}
