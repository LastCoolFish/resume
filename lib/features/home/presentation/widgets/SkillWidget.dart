import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../styles/sizes.dart';
import '../../data/resume_data.dart';
import 'TagChip.dart';

class SkillWidget extends StatefulWidget {
  final String skillName;
  final List<String> additionalSkills;
  final bool animateHint;

  const SkillWidget({
    super.key,
    required this.skillName,
    required this.additionalSkills,
    this.animateHint = false,
  });

  @override
  State<SkillWidget> createState() => _SkillWidgetState();
}

class _SkillWidgetState extends State<SkillWidget>
    with SingleTickerProviderStateMixin {
  bool _expanded = false;
  bool _hintStarted = false;
  bool _interacted = false;
  late final AnimationController _hintController = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_hintStarted &&
        widget.animateHint &&
        widget.additionalSkills.isNotEmpty) {
      _hintStarted = true;
      if (!MediaQuery.disableAnimationsOf(context)) _startHintWhenReady();
    }
  }

  Future<void> _startHintWhenReady() async {
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted) return;
    try {
      await Future.wait([
        GoogleFonts.pendingFonts(),
        precacheImage(AssetImage(ResumeData.photoAsset), context),
        precacheImage(const AssetImage('assets/images/github.png'), context),
      ]);
    } catch (_) {
      // Если шрифты не загрузились, используем запасной шрифт.
    }
    await WidgetsBinding.instance.endOfFrame;
    if (mounted && !_interacted && !MediaQuery.disableAnimationsOf(context)) {
      _hintController.forward();
    }
  }

  @override
  void dispose() {
    _hintController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                widget.skillName,
                style: TextStyle(
                  fontSize: AppSizes.baseTextSize,
                  fontWeight: FontWeight.w600,
                  color: scheme.onSurface,
                ),
              ),
            ),
            if (widget.additionalSkills.isNotEmpty)
              Semantics(
                expanded: _expanded,
                child: IconButton(
                  tooltip:
                      '${_expanded ? 'Скрыть' : 'Показать'} поднавыки: ${widget.skillName}',
                  onPressed: () {
                    _interacted = true;
                    _hintController.reset();
                    setState(() => _expanded = !_expanded);
                  },
                  color: scheme.primary,
                  icon: AnimatedBuilder(
                    animation: _hintController,
                    builder:
                        (context, child) => Transform.rotate(
                          angle:
                              2 *
                              math.pi *
                              Curves.easeOutBack.transform(
                                _hintController.value,
                              ),
                          child: child,
                        ),
                    child: AnimatedRotation(
                      turns: _expanded ? 0.25 : 0,
                      duration: const Duration(milliseconds: 280),
                      curve: Curves.easeInOut,
                      child: const Icon(Icons.chevron_right),
                    ),
                  ),
                ),
              ),
          ],
        ),
        AnimatedCrossFade(
          duration: const Duration(milliseconds: 280),
          sizeCurve: Curves.easeInOut,
          alignment: Alignment.topCenter,
          crossFadeState:
              _expanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
          firstChild: const SizedBox(width: double.infinity),
          secondChild: Padding(
            padding: const EdgeInsets.only(left: 12, bottom: 12),
            child: Wrap(
              spacing: 6,
              runSpacing: 6,
              children:
                  widget.additionalSkills
                      .map(
                        (skill) => TagChip(
                          text: skill,
                          background: scheme.secondaryContainer,
                          foreground: scheme.onSecondaryContainer,
                        ),
                      )
                      .toList(),
            ),
          ),
        ),
      ],
    );
  }
}
