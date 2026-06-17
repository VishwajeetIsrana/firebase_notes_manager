import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_notes_manager/core/theme/app_theme.dart';
import 'package:firebase_notes_manager/domain/entities/note.dart';

class NoteCard extends StatelessWidget {
  final Note note;
  final int colorIndex;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const NoteCard({
    super.key,
    required this.note,
    required this.colorIndex,
    required this.onTap,
    required this.onDelete,
  });

  String _plainText(String desc) {
    if (desc.startsWith('{')) {
      try {
        return (json.decode(desc) as Map<String, dynamic>)['t'] as String? ??
            '';
      } catch (_) {}
    }
    return desc;
  }

  @override
  Widget build(BuildContext context) {
    final bgColor =
        AppColors.noteCardColors[colorIndex % AppColors.noteCardColors.length];
    final plain = _plainText(note.description);
    final items = plain
        .split('\n')
        .where((l) => l.trim().isNotEmpty)
        .take(12)
        .toList();
    final isList = items.length > 1;

    return GestureDetector(
      onTap: onTap,
      onLongPress: onDelete,
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    note.title,
                    style: TextStyle(
                      fontFamily: GoogleFonts.robotoSlab().fontFamily,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppColors.gray800,
                      height: 1.3,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: onDelete,
                  child: Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.05),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      Icons.close,
                      size: 14,
                      color: AppColors.gray500.withValues(alpha: 0.7),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            if (plain.isNotEmpty)
              Expanded(
                child: isList
                    ? ListView(
                        padding: EdgeInsets.zero,
                        children: [
                          for (final item in items)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 4),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 5,
                                    height: 5,
                                    margin: const EdgeInsets.only(
                                      top: 5,
                                      right: 8,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.gray700.withValues(
                                        alpha: 0.6,
                                      ),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      item,
                                      style: const TextStyle(
                                        fontSize: 11,
                                        color: AppColors.gray700,
                                        height: 1.4,
                                      ),
                                      maxLines: 3,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      )
                    : Text(
                        plain,
                        style: const TextStyle(
                          fontSize: 11,
                          color: AppColors.gray700,
                          height: 1.5,
                        ),
                        maxLines: 12,
                        overflow: TextOverflow.ellipsis,
                      ),
              ),
          ],
        ),
      ),
    );
  }
}
