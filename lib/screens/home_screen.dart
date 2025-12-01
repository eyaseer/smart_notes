import 'package:flutter/material.dart';
import '../models/note_model.dart';
import '../services/database_service.dart';
import '../widgets/note_card.dart';
import '../widgets/app_button.dart';
import '../widgets/input_field.dart';
import '../utils/styles.dart';
import '../utils/colors.dart';

/// Home screen - main notes list view
class HomeScreen extends StatefulWidget {
  final DatabaseService dbService;

  const HomeScreen({Key? key, required this.dbService}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<List<Note>> _notesFuture;
  bool _isGridView = false;
  bool _isSearching = false;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadNotes();
  }

  void _loadNotes() {
    setState(() {
      _notesFuture = widget.dbService.getAllNotes();
    });
  }

  Future<void> _deleteNote(String id) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete Note'),
        content: Text('Are you sure you want to delete this note?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirmed ?? false) {
      await widget.dbService.deleteNote(id);
      _loadNotes();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Note deleted')),
      );
    }
  }

  Future<void> _togglePin(String id) async {
    await widget.dbService.togglePin(id);
    _loadNotes();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: _isSearching
            ? TextField(
                controller: _searchController,
                autofocus: true,
                decoration: InputDecoration(
                  hintText: 'Search notes...',
                  border: InputBorder.none,
                  hintStyle: TextStyle(
                    color: isDark
                        ? AppColors.darkSubtext
                        : AppColors.lightSubtext,
                  ),
                ),
                style: isDark ? AppStyles.darkBodyMedium : AppStyles.lightBodyMedium,
                onChanged: (value) {
                  setState(() {
                    if (value.isEmpty) {
                      _loadNotes();
                    } else {
                      _notesFuture = widget.dbService.searchNotes(value);
                    }
                  });
                },
              )
            : Text('AI Smart Notes'),
        elevation: 0,
        actions: [
          if (!_isSearching)
            IconButton(
              icon: Icon(Icons.search),
              onPressed: () {
                setState(() => _isSearching = true);
              },
            ),
          if (_isSearching)
            IconButton(
              icon: Icon(Icons.close),
              onPressed: () {
                setState(() {
                  _isSearching = false;
                  _searchController.clear();
                  _loadNotes();
                });
              },
            ),
          IconButton(
            icon: Icon(_isGridView ? Icons.view_list : Icons.grid_view),
            onPressed: () {
              setState(() => _isGridView = !_isGridView);
            },
          ),
        ],
      ),
      body: FutureBuilder<List<Note>>(
        future: _notesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                'Error loading notes: ${snapshot.error}',
                textAlign: TextAlign.center,
              ),
            );
          }

          final notes = snapshot.data ?? [];

          if (notes.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.note_outlined,
                    size: 64,
                    color: isDark
                        ? AppColors.darkSubtext
                        : AppColors.lightSubtext,
                  ),
                  SizedBox(height: 16),
                  Text(
                    'No notes yet',
                    style: isDark
                        ? AppStyles.darkHeadingSmall
                        : AppStyles.lightHeadingSmall,
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Create your first note to get started',
                    style: isDark
                        ? AppStyles.darkBodySmall
                        : AppStyles.lightBodySmall,
                  ),
                ],
              ),
            );
          }

          // Separate pinned and unpinned notes
          final pinnedNotes = notes.where((n) => n.isPinned).toList();
          final unpinnedNotes = notes.where((n) => !n.isPinned).toList();

          if (_isGridView) {
            return GridView.builder(
              padding: EdgeInsets.all(AppStyles.paddingMedium),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: AppStyles.paddingMedium,
                mainAxisSpacing: AppStyles.paddingMedium,
                childAspectRatio: 1.2,
              ),
              itemCount: notes.length,
              itemBuilder: (context, index) {
                final note = notes[index];
                return _buildNoteGridItem(context, note, isDark);
              },
            );
          }

          // List view
          return ListView(
            children: [
              if (pinnedNotes.isNotEmpty) ...[
                Padding(
                  padding: EdgeInsets.all(AppStyles.paddingMedium),
                  child: Text(
                    'Pinned',
                    style: isDark
                        ? AppStyles.darkBodySmall
                        : AppStyles.lightBodySmall,
                  ),
                ),
                ...pinnedNotes.map((note) => NoteCard(
                  note: note,
                  onTap: () => Navigator.pushNamed(
                    context,
                    '/view_note',
                    arguments: note,
                  ),
                  onDelete: () => _deleteNote(note.id),
                  onPin: () => _togglePin(note.id),
                )),
              ],
              if (unpinnedNotes.isNotEmpty) ...[
                if (pinnedNotes.isNotEmpty)
                  Padding(
                    padding: EdgeInsets.all(AppStyles.paddingMedium),
                    child: Text(
                      'Other Notes',
                      style: isDark
                          ? AppStyles.darkBodySmall
                          : AppStyles.lightBodySmall,
                    ),
                  ),
                ...unpinnedNotes.map((note) => NoteCard(
                  note: note,
                  onTap: () => Navigator.pushNamed(
                    context,
                    '/view_note',
                    arguments: note,
                  ),
                  onDelete: () => _deleteNote(note.id),
                  onPin: () => _togglePin(note.id),
                )),
              ],
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final result = await Navigator.pushNamed(
            context,
            '/add_note',
          );
          if (result == true) {
            _loadNotes();
          }
        },
        icon: Icon(Icons.add),
        label: Text('New Note'),
      ),
    );
  }

  Widget _buildNoteGridItem(BuildContext context, Note note, bool isDark) {
    final cardColor = isDark ? AppColors.darkCard : AppColors.lightCard;
    final textColor = isDark ? AppColors.darkText : AppColors.lightText;
    final subtextColor = isDark ? AppColors.darkSubtext : AppColors.lightSubtext;

    return GestureDetector(
      onTap: () => Navigator.pushNamed(
        context,
        '/view_note',
        arguments: note,
      ),
      child: Card(
        color: cardColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppStyles.radiusLarge),
        ),
        child: Padding(
          padding: EdgeInsets.all(AppStyles.paddingMedium),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      note.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: textColor,
                      ),
                    ),
                  ),
                  if (note.isPinned)
                    Icon(Icons.push_pin, size: 14, color: AppColors.lightPrimary),
                ],
              ),
              SizedBox(height: 8),
              Expanded(
                child: Text(
                  note.content,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 12, color: subtextColor),
                ),
              ),
              SizedBox(height: 8),
              Text(
                '${note.content.split(' ').length} words',
                style: TextStyle(fontSize: 10, color: subtextColor),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
