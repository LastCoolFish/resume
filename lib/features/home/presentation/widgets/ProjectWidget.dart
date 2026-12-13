import 'package:flutter/material.dart';

import '../../../../core/open_url.dart';
import '../../../../styles/sizes.dart';
import '../../domain/models/ProjectEntity.dart';
import 'TagChip.dart';

class ProjectWidget extends StatelessWidget {
  final ProjectEntity entity;

  const ProjectWidget({super.key, required this.entity});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final url = entity.url;

    final title = Text(
      entity.name,
      style: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        color: url != null ? scheme.primary : scheme.outline,
      ),
    );

    final actions = <Widget>[
      if (url != null)
        IconButton(
          tooltip: 'Открыть ${entity.name} на GitHub',
          onPressed: () => openUrl(url),
          style: IconButton.styleFrom(
            backgroundColor: scheme.surfaceContainerLow,
            shape: const CircleBorder(),
            minimumSize: const Size(44, 44),
            maximumSize: const Size(44, 44),
            padding: const EdgeInsets.all(8),
            side: BorderSide(color: scheme.outlineVariant),
          ),
          icon: Image.asset(
            'assets/images/github.png',
            width: 28,
            height: 28,
            color: scheme.brightness == Brightness.dark ? scheme.primary : null,
            excludeFromSemantics: true,
          ),
        ),
    ];

    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        title,
        const SizedBox(height: 6),
        Text(
          entity.description,
          style: TextStyle(fontSize: AppSizes.accentTextSize),
        ),
        if (entity.stack.isNotEmpty) ...[
          const SizedBox(height: 12),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children:
                entity.stack
                    .map(
                      (s) => TagChip(
                        text: s,
                        background: scheme.secondaryContainer,
                        foreground: scheme.onSecondaryContainer,
                      ),
                    )
                    .toList(),
          ),
        ],
      ],
    );

    // Каждый проект — отдельная карточка с рамкой.
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: scheme.surfaceContainer,
        border: Border.all(color: scheme.outlineVariant),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(child: content),
          if (actions.isNotEmpty) ...[
            const SizedBox(width: 16),
            Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 8,
              children: actions,
            ),
          ],
        ],
      ),
    );
  }
}
