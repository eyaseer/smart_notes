import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../models/note_model.dart';
import '../services/database_service.dart';
import '../widgets/app_button.dart';
import '../widgets/input_field.dart';
import '../utils/styles.dart';
import '../utils/colors.dart';
import '../utils/helpers.dart';

/// Add new note screen
class AddNoteScreen extends StatefulWidget {
  final DatabaseService dbService;

  const AddNoteScreen({
    Key? key,
    required this.dbService,
  }) : super(key: key);

  @override
  State<AddNoteScreen> createState() => _AddNoteScreenState();
}

class _AddNoteScreenState extends State<AddNoteScreen> {
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  final _tagController = TextEditingController();
  final List<String> _tags = [];
  final List<String> _attachments = [];
  bool _isLoading = false;

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    _tagController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    try {
      final image = await picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        setState(() {
          _attachments.add(image.path);
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Image attached')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error picking image: $e')),
      );
    }
  }

  Future<void> _addTag() async {
    if (_tagController.text.isNotEmpty) {
      setState(() {
        _tags.add(_tagController.text.trim());
        _tagController.clear();
      });
    }
  }

  void _removeTag(int index) {
    setState(() => _tags.removeAt(index));
  }

  Future<void> _saveNote() async {
    if (_titleController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please enter a title')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final note = Note(
        id: HelperFunctions.generateId(),
        title: _titleController.text.trim(),
        content: _contentController.text.trim(),
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        isPinned: false,
        attachments: _attachments,
        tags: _tags,
      );

      await widget.dbService.saveNote(note);
      Navigator.pop(context, true);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Note saved successfully')),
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
        title: Text('Create Note'),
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
              hint: 'Enter your notes here...',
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
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _tagController,
                    decoration: InputDecoration(
                      hintText: 'Add tag...',
                      border: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(AppStyles.radiusMedium),
                      ),
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: AppStyles.paddingMedium,
                        vertical: AppStyles.paddingSmall,
                      ),
                    ),
                    onSubmitted: (_) => _addTag(),
                  ),
                ),
                SizedBox(width: AppStyles.paddingSmall),
                IconButton(
                  icon: Icon(Icons.add_circle),
                  onPressed: _addTag,
                ),
              ],
            ),
            if (_tags.isNotEmpty) ...[
              SizedBox(height: AppStyles.paddingMedium),
              Wrap(
                spacing: AppStyles.paddingSmall,
                children: _tags
                    .asMap()
                    .entries
                    .map((entry) => Chip(
                  label: Text(entry.value),
                  onDeleted: () => _removeTag(entry.key),
                ))
                    .toList(),
              ),
            ],
            SizedBox(height: AppStyles.paddingLarge),

            // Attachments
            AppButton(
              label: 'Add Attachment',
              isOutlined: true,
              icon: Icons.attach_file,
              fullWidth: true,
              onPressed: _pickImage,
            ),
            if (_attachments.isNotEmpty) ...[
              SizedBox(height: AppStyles.paddingMedium),
              Text(
                'Attachments (${_attachments.length})',
                style:
                    isDark ? AppStyles.darkBodySmall : AppStyles.lightBodySmall,
              ),
              SizedBox(height: AppStyles.paddingSmall),
              ..._attachments.asMap().entries.map((entry) => Padding(
                padding: EdgeInsets.only(bottom: AppStyles.paddingSmall),
                child: Row(
                  children: [
                    Icon(Icons.image, size: 20),
                    SizedBox(width: AppStyles.paddingSmall),
                    Expanded(
                      child: Text(
                        entry.value.split('/').last,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.close, size: 18),
                      onPressed: () {
                        setState(() => _attachments.removeAt(entry.key));
                      },
                    ),
                  ],
                ),
              )),
            ],
            SizedBox(height: AppStyles.paddingLarge),

            // Save button
            AppButton(
              label: 'Save Note',
              isLoading: _isLoading,
              onPressed: _saveNote,
              fullWidth: true,
            ),
            SizedBox(height: AppStyles.paddingMedium),
          ],
        ),
      ),
    );
  }
}
