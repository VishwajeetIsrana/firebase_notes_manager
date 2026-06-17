import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_notes_manager/core/theme/app_theme.dart';
import 'package:firebase_notes_manager/core/utils/validators.dart';
import 'package:firebase_notes_manager/domain/entities/note.dart';
import 'package:firebase_notes_manager/presentation/common/loading_overlay.dart';
import 'package:firebase_notes_manager/presentation/providers/auth_provider.dart';
import 'package:firebase_notes_manager/presentation/providers/note_provider.dart';
import 'package:firebase_notes_manager/presentation/screens/notes/rich_text_controller.dart';

class AddEditNoteScreen extends ConsumerStatefulWidget {
  final Note? note;

  const AddEditNoteScreen({super.key, this.note});

  @override
  ConsumerState<AddEditNoteScreen> createState() => _AddEditNoteScreenState();
}

class _AddEditNoteScreenState extends ConsumerState<AddEditNoteScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final RichTextEditingController _bodyController;
  bool _isLoading = false;

  bool get _isEditing => widget.note != null;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.note?.title ?? '');
    _bodyController = RichTextEditingController(
      formattedText: widget.note?.description ?? '',
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  Future<void> _delete() async {
    if (!_isEditing) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Note'),
        content: const Text('Are you sure you want to delete this note?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text(
              'Delete',
              style: TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      try {
        await ref.read(deleteNoteUseCaseProvider).call(noteId: widget.note!.id);
        if (mounted) Navigator.of(context).pop();
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Failed to delete'),
              backgroundColor: AppColors.error,
            ),
          );
        }
      }
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);
    try {
      if (_isEditing) {
        await ref
            .read(updateNoteUseCaseProvider)
            .call(
              note: widget.note!.copyWith(
                title: _titleController.text.trim(),
                description: _bodyController.formattedText,
                updatedAt: DateTime.now(),
              ),
            );
      } else {
        final userId = ref.read(authStateProvider).valueOrNull?.uid;
        if (userId == null) throw Exception('User not logged in');
        await ref
            .read(addNoteUseCaseProvider)
            .call(
              userId: userId,
              title: _titleController.text.trim(),
              description: _bodyController.formattedText,
            );
      }
      if (mounted) Navigator.of(context).pop();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to save'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: LoadingOverlay(
        isLoading: _isLoading,
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              Expanded(
                child: Form(
                  key: _formKey,
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 12),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Container(
                            color: AppColors.gray100,
                            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                            child: TextFormField(
                              controller: _titleController,
                              validator: Validators.validateNoteTitle,
                              style: TextStyle(
                                fontFamily: GoogleFonts.robotoSlab().fontFamily,
                                fontSize: 24,
                                fontWeight: FontWeight.w700,
                                letterSpacing: -0.03,
                                height: 1.2,
                                color: AppColors.black,
                              ),
                              decoration: const InputDecoration(
                                hintText: 'Title',
                                hintStyle: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.gray400,
                                ),
                                border: InputBorder.none,
                                enabledBorder: InputBorder.none,
                                focusedBorder: InputBorder.none,
                                contentPadding: EdgeInsets.zero,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Container(
                            color: AppColors.gray100,
                            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                            child: TextFormField(
                              controller: _bodyController,
                              maxLines: null,
                              minLines: 5,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                                height: 1.6,
                                color: AppColors.gray700,
                              ),
                              decoration: const InputDecoration(
                                hintText: 'Start writing...',
                                hintStyle: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.gray400,
                                ),
                                border: InputBorder.none,
                                enabledBorder: InputBorder.none,
                                focusedBorder: InputBorder.none,
                                contentPadding: EdgeInsets.zero,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              _buildToolbar(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(
              Icons.arrow_back_rounded,
              color: AppColors.gray800,
              size: 24,
            ),
            onPressed: () => Navigator.of(context).pop(),
          ),
          const Spacer(),
          if (_isEditing)
            _headerAsset('assets/images/delete.png', 'Delete', _delete),
          if (_isEditing) const SizedBox(width: 4),
          _headerAsset('assets/images/save.png', 'Save', _save),
          const SizedBox(width: 4),
        ],
      ),
    );
  }

  Widget _headerAsset(String assetPath, String tooltip, VoidCallback? onTap) {
    return IconButton(
      icon: Image.asset(
        assetPath,
        width: 22,
        height: 22,
        color: AppColors.gray700,
      ),
      onPressed: onTap,
      tooltip: tooltip,
    );
  }

  void _applyFormat(RichFormat format) {
    _bodyController.toggleFormat(format);
  }

  Widget _buildToolbar() {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.dark,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 25,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _toolbarIcon(Icons.format_bold_rounded, RichFormat.bold),
          _toolbarIcon(Icons.format_italic_rounded, RichFormat.italic),
          _toolbarIcon(Icons.format_underline_rounded, RichFormat.underline),
          _toolbarIcon(
            Icons.format_strikethrough_rounded,
            RichFormat.strikethrough,
          ),
        ],
      ),
    );
  }

  Widget _toolbarIcon(IconData icon, RichFormat format) {
    return IconButton(
      icon: Icon(icon, color: Colors.white, size: 20),
      onPressed: () => _applyFormat(format),
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
      splashRadius: 22,
      tooltip: switch (format) {
        RichFormat.bold => 'Bold',
        RichFormat.italic => 'Italic',
        RichFormat.underline => 'Underline',
        RichFormat.strikethrough => 'Strikethrough',
      },
    );
  }
}
