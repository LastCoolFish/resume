import 'package:flutter/material.dart';

import '../../../../styles/themes.dart';

/// Секция основной колонки: заголовок, линия и содержимое.
class ChapterWidget extends StatelessWidget {
  final String header;
  final Widget content;

  const ChapterWidget({super.key, required this.header, required this.content});

  @override
  Widget build(BuildContext context) {
    ColorScheme theme = Theme.of(context).colorScheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          header,
          style: AppTextStyles.heading(context).copyWith(letterSpacing: 0.6),
        ),
        SizedBox(height: 8),
        Container(height: 1, color: theme.outlineVariant),
        SizedBox(height: 16),
        content,
      ],
    );
  }
}
