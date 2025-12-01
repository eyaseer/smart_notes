import 'package:flutter/material.dart';
import '../models/note_model.dart';
import '../services/database_service.dart';
import '../widgets/app_button.dart';
import '../widgets/input_field.dart';
import '../utils/styles.dart';
import '../utils/colors.dart';

/// Edit note screen
class EditNoteScreen extends StatefulWidget {
  final Note note;
  final DatabaseService dbService;

  const EditNoteScreen({
    Key? key,
    required this.note,
    required this.dbService,
  }) : super(key: key);

  @override
  State<EditNoteScreen> createState() => _EditNoteScreenState();
}

class _EditNoteScreenState extends State<EditNoteScreen> {
  late TextEditingController _titleController;
  late TextEditingController _contentController;
  late List<String> _tags;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.note.title);
    _contentController = TextEditingController(text: widget.note.content);
    _tags = List.from(widget.note.tags);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  Future<void> _saveChanges() async {
    if (_titleController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please enter a title')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final updatedNote = Note(
        id: widget.note.id,
        title: _titleController.text.trim(),
        content: _contentController.text.trim(),
        createdAt: widget.note.createdAt,
        updatedAt: DateTime.now(),
        isPinned: widget.note.isPinned,
        attachments: widget.note.attachments,
        tags: _tags,
      );

      await widget.dbService.saveNote(updatedNote);
      Navigator.pop(context, true);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Note updated successfully')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error saving note: $e')),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text('Edit Note'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppStyles.paddingMedium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title input
            InputField(
              label: 'Title',
              hint: 'Enter note title...',
              controller: _titleController,
              textInputAction: TextInputAction.next,
            ),
            SizedBox(height: AppStyles.paddingLarge),

            // Content input
            InputField(
              label: 'Content',
              hint: 'Edit your notes here...',
              controller: _contentController,
              maxLines: 10,
              minLines: 6,
              textInputAction: TextInputAction.newline,
            ),
            SizedBox(height: AppStyles.paddingLarge),

            // Tags section
            Text(
              'Tags',
              style: isDark ? AppStyles.darkBodyMedium : AppStyles.lightBodyMedium,
            ),
            SizedBox(height: AppStyles.paddingSmall),
            if (_tags.isNotEmpty) ...[
              Wrap(
                spacing: AppStyles.paddingSmall,
                children: _tags
                    .asMap()
                    .entries
                    .map((entry) => Chip(
                  label: Text(entry.value),
                  onDeleted: () {
                    setState(() => _tags.removeAt(entry.key));
                  },
                ))
                    .toList(),
              ),
              SizedBox(height: AppStyles.paddingLarge),
            ],

            // Save button
            AppButton(
              label: 'Save Changes',
              isLoading: _isLoading,
              onPressed: _saveChanges,
              fullWidth: true,
            ),
            SizedBox(height: AppStyles.paddingMedium),
          ],
        ),
      ),
    );
  }
}
