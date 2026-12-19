import 'package:flutter/material.dart';

import '../../../core/constant/library_theme.dart';

class LibraryStatusBadge extends StatelessWidget {
  const LibraryStatusBadge({
    super.key,
    required this.label,
    required this.status,
  });

  final String label;
  final String status;

  @override
  Widget build(BuildContext context) {
    final normalized = status.toLowerCase();
    Color color;
    if (normalized.contains('sent') ||
        normalized.contains('إرسال') ||
        normalized.contains('received') ||
        normalized.contains('مستلمة')) {
      color = LibraryTheme.success;
    } else if (normalized.contains('warning') ||
        normalized.contains('تحضير') ||
        normalized.contains('pending')) {
      color = LibraryTheme.warning;
    } else if (normalized.contains('error') ||
        normalized.contains('reject') ||
        normalized.contains('cancel')) {
      color = LibraryTheme.error;
    } else {
      color = LibraryTheme.info;
    }

    return Container(
      constraints: const BoxConstraints(maxWidth: 190),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(LibraryTheme.radiusSmall),
        border: Border.all(color: color.withValues(alpha: 0.25)),
      ),
      child: Text(
        label,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}
