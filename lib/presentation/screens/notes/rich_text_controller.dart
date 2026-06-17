import 'dart:convert';
import 'package:flutter/material.dart';

enum RichFormat { bold, italic, underline, strikethrough }

class FormatSpan {
  int start;
  int end;
  int mask;

  FormatSpan({required this.start, required this.end, required this.mask});

  bool get hasBold => mask & 1 != 0;
  bool get hasItalic => mask & 2 != 0;
  bool get hasUnderline => mask & 4 != 0;
  bool get hasStrikethrough => mask & 8 != 0;

  Map<String, dynamic> toJson() => {'s': start, 'e': end, 'm': mask};

  bool overlaps(int s, int e) => start < e && end > s;
}

class RichTextEditingController extends TextEditingController {
  List<FormatSpan> _formats = [];

  RichTextEditingController({String? formattedText}) {
    if (formattedText != null && formattedText.isNotEmpty) {
      _parseText(formattedText);
    }
  }

  String get formattedText {
    if (_formats.isEmpty) return text;
    return json.encode({
      't': text,
      'f': _formats.map((f) => f.toJson()).toList(),
    });
  }

  void _parseText(String input) {
    if (input.startsWith('{')) {
      try {
        final data = json.decode(input) as Map<String, dynamic>;
        text = data['t'] as String? ?? '';
        final list = data['f'] as List<dynamic>? ?? [];
        _formats = list.map((e) {
          final m = e as Map<String, dynamic>;
          return FormatSpan(
            start: m['s'] as int,
            end: m['e'] as int,
            mask: m['m'] as int,
          );
        }).toList();
        _normalize();
        return;
      } catch (_) {}
    }
    text = input;
  }

  void toggleFormat(RichFormat format) {
    final s = selection;
    if (!s.isValid || s.isCollapsed || s.start == s.end) return;
    _applyFormat(s.start, s.end, _maskFor(format));
    notifyListeners();
  }

  int _maskFor(RichFormat f) {
    switch (f) {
      case RichFormat.bold:
        return 1;
      case RichFormat.italic:
        return 2;
      case RichFormat.underline:
        return 4;
      case RichFormat.strikethrough:
        return 8;
    }
  }

  void _applyFormat(int rangeStart, int rangeEnd, int mask) {
    bool hasSame = false;
    final newFormats = <FormatSpan>[];

    for (final f in _formats) {
      if (!f.overlaps(rangeStart, rangeEnd)) {
        newFormats.add(f);
        continue;
      }
      if (f.mask == mask) {
        hasSame = true;
        if (f.start < rangeStart) {
          newFormats.add(
            FormatSpan(start: f.start, end: rangeStart, mask: f.mask),
          );
        }
        if (f.end > rangeEnd) {
          newFormats.add(FormatSpan(start: rangeEnd, end: f.end, mask: f.mask));
        }
      } else {
        if (f.start < rangeStart) {
          newFormats.add(
            FormatSpan(start: f.start, end: rangeStart, mask: f.mask),
          );
        }
        if (f.end > rangeEnd) {
          newFormats.add(FormatSpan(start: rangeEnd, end: f.end, mask: f.mask));
        }
      }
    }

    if (!hasSame) {
      newFormats.add(FormatSpan(start: rangeStart, end: rangeEnd, mask: mask));
    }

    _formats = newFormats;
    _normalize();
  }

  void _normalize() {
    if (_formats.isEmpty) return;
    _formats.sort((a, b) => a.start.compareTo(b.start));
    final merged = <FormatSpan>[_formats.first];
    for (int i = 1; i < _formats.length; i++) {
      final last = merged.last;
      final cur = _formats[i];
      if (cur.start <= last.end && cur.mask == last.mask) {
        last.end = cur.end > last.end ? cur.end : last.end;
      } else {
        merged.add(cur);
      }
    }
    _formats = merged;
  }

  @override
  TextSpan buildTextSpan({
    required BuildContext context,
    TextStyle? style,
    required bool withComposing,
  }) {
    if (_formats.isEmpty || text.isEmpty) {
      return super.buildTextSpan(
        context: context,
        style: style,
        withComposing: withComposing,
      );
    }

    final baseStyle = style ?? const TextStyle();
    final len = text.length;
    final segments = <(int, int, int)>[];
    int pos = 0;

    final sorted = List<FormatSpan>.from(_formats)
      ..sort((a, b) => a.start.compareTo(b.start));

    for (final f in sorted) {
      final fs = f.start.clamp(0, len);
      final fe = f.end.clamp(0, len);
      if (fs >= fe || fe <= pos) continue;
      if (fs > pos) {
        segments.add((pos, fs, 0));
      }
      segments.add((fs, fe, f.mask));
      pos = fe;
    }
    if (pos < len) {
      segments.add((pos, len, 0));
    }

    final children = <TextSpan>[];
    for (final seg in segments) {
      final mask = seg.$3;
      if (mask == 0) {
        children.add(TextSpan(text: text.substring(seg.$1, seg.$2)));
      } else {
        children.add(
          TextSpan(
            text: text.substring(seg.$1, seg.$2),
            style: _buildStyle(baseStyle, mask),
          ),
        );
      }
    }

    return TextSpan(style: baseStyle, children: children);
  }

  @override
  set value(TextEditingValue newValue) {
    final oldText = text;
    super.value = newValue;
    _adjustFormats(oldText, newValue.text);
  }

  void _adjustFormats(String oldText, String newText) {
    if (_formats.isEmpty) return;
    final diff = newText.length - oldText.length;
    if (diff == 0) return;
    _formats.removeWhere((f) => f.start >= text.length);
    for (final f in _formats) {
      if (f.end > text.length) f.end = text.length;
    }
  }

  TextStyle _buildStyle(TextStyle base, int mask) {
    TextStyle s = base;
    if (mask & 1 != 0) {
      s = s.copyWith(fontWeight: FontWeight.w700);
    }
    if (mask & 2 != 0) {
      s = s.copyWith(fontStyle: FontStyle.italic);
    }
    if (mask & 4 != 0) {
      s = s.copyWith(decoration: TextDecoration.underline);
    }
    if (mask & 8 != 0) {
      s = s.copyWith(decoration: TextDecoration.lineThrough);
    }
    return s;
  }

  @override
  void dispose() {
    _formats = [];
    super.dispose();
  }
}

String extractPlainText(String description) {
  if (description.startsWith('{')) {
    try {
      final data = json.decode(description) as Map<String, dynamic>;
      return data['t'] as String? ?? '';
    } catch (_) {}
  }
  return description;
}
