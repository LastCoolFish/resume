import 'package:flutter/material.dart';

import '../../../../core/open_url.dart';
import '../../../../styles/sizes.dart';
import '../../../../styles/themes.dart';
import '../../data/resume_data.dart';
import '../../domain/models/LanguageEntity.dart';
import 'SkillWidget.dart';

/// Боковая колонка (светло-серая, как на umerenkov.dev):
/// фото, имя, контакты, навыки, языки.
class SidebarWidget extends StatelessWidget {
  const SidebarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      color: scheme.surfaceContainerLow,
      padding: AppSizes.sidebarPaddings,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Center(child: _Avatar()),
          const SizedBox(height: 20),
          Text(
            ResumeData.name,
            textAlign: TextAlign.center,
            style: AppTextStyles.heading(
              context,
              size: AppSizes.nameTextSize,
              height: 1.25,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            ResumeData.job,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: scheme.primary,
            ),
          ),
          const SizedBox(height: 32),
          _SidebarSection(
            header: "КОНТАКТЫ",
            child: Column(
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.start,
              children:
                  ResumeData.contacts
                      .map((c) => _ContactRow(contact: c))
                      .toList(),
            ),
          ),
          const SizedBox(height: AppSizes.intergroupPadding),
          _SidebarSection(
            header: "КЛЮЧЕВЫЕ НАВЫКИ",
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 4,
              children:
                  ResumeData.skills.entries
                      .map(
                        (s) => SkillWidget(
                          key: ValueKey(s.key),
                          skillName: s.key,
                          additionalSkills: s.value,
                          animateHint: s.key == ResumeData.skills.keys.first,
                        ),
                      )
                      .toList(),
            ),
          ),
          const SizedBox(height: AppSizes.intergroupPadding),
          _SidebarSection(
            header: "ЯЗЫКИ",
            child: Column(
              spacing: 10,
              children:
                  ResumeData.languages
                      .map((l) => _LanguageRow(language: l))
                      .toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      width: AppSizes.avatarSize,
      height: AppSizes.avatarSize,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: scheme.outlineVariant, width: 2),
      ),
      child: ClipOval(
        child: Image.asset(
          ResumeData.photoAsset,
          fit: BoxFit.cover,
          alignment: const Alignment(0, -0.22),
        ),
      ),
    );
  }
}

class _SidebarSection extends StatelessWidget {
  final String header;
  final Widget child;

  const _SidebarSection({required this.header, required this.child});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          header,
          style: AppTextStyles.heading(
            context,
            size: 13,
          ).copyWith(letterSpacing: 1),
        ),
        const SizedBox(height: 8),
        Container(height: 1, color: scheme.outlineVariant),
        const SizedBox(height: 14),
        child,
      ],
    );
  }
}

class _ContactRow extends StatelessWidget {
  final ContactItem contact;

  const _ContactRow({required this.contact});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final url = contact.url;

    final row = Row(
      children: [
        Icon(contact.icon, size: 18, weight: 600, color: scheme.primary),
        const SizedBox(width: 10),
        Flexible(
          child: Text(
            contact.text,
            style: TextStyle(
              fontSize: AppSizes.accentTextSize,
              color: url != null ? scheme.primary : scheme.outline,
              decoration: url != null ? TextDecoration.underline : null,
              decorationColor: scheme.primary.withValues(alpha: 0.5),
            ),
          ),
        ),
      ],
    );

    if (url == null) return row;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(onTap: () => openUrl(url), child: row),
    );
  }
}

class _LanguageRow extends StatelessWidget {
  final LanguageEntity language;

  const _LanguageRow({required this.language});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                language.name,
                style: TextStyle(
                  fontSize: AppSizes.accentTextSize,
                  fontWeight: FontWeight.w600,
                  color: scheme.outline,
                ),
              ),
              Text(
                language.levelLabel,
                style: TextStyle(
                  fontSize: AppSizes.baseTextSize - 1,
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        Row(
          spacing: 4,
          children: List.generate(LanguageEntity.maxLevel, (i) {
            final filled = i < language.level;
            return Container(
              width: 9,
              height: 9,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: filled ? scheme.primary : Colors.transparent,
                border: Border.all(color: scheme.primary, width: 1.2),
              ),
            );
          }),
        ),
      ],
    );
  }
}
