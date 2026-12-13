import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:resume/styles/themes.dart';

import 'core/resume_pdf.dart';
import 'features/home/presentation/pages/HomePage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('ru', null);
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _dark = false;
  bool _exporting = false;

  void _showQr(BuildContext context) {
    final url = Uri.base.toString();
    showDialog<void>(
      context: context,
      builder:
          (dialogContext) => AlertDialog(
            title: const Text('QR-код резюме'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                QrImageView(
                  data: url,
                  size: 220,
                  backgroundColor: Colors.white,
                ),
                const SizedBox(height: 12),
                SelectableText(url, textAlign: TextAlign.center),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () async {
                  await Clipboard.setData(ClipboardData(text: url));
                  if (dialogContext.mounted) Navigator.pop(dialogContext);
                },
                child: const Text('Копировать ссылку'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text('Закрыть'),
              ),
            ],
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Resume',
      theme: AppTheme.liteTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: _dark ? ThemeMode.dark : ThemeMode.light,
      home: Builder(
        builder:
            (context) => Scaffold(
              floatingActionButtonLocation: const _TopRightActionLocation(),
              floatingActionButton: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _ActionButton(
                    tooltip: _dark ? 'Светлая тема' : 'Тёмная тема',
                    icon:
                        _dark
                            ? Icons.light_mode_outlined
                            : Icons.dark_mode_outlined,
                    onPressed: () => setState(() => _dark = !_dark),
                  ),
                  const SizedBox(height: 8),
                  _ActionButton(
                    tooltip: 'Скачать PDF',
                    icon: Icons.picture_as_pdf_outlined,
                    onPressed:
                        _exporting
                            ? null
                            : () => _exportPdfWithContext(context),
                  ),
                  const SizedBox(height: 8),
                  _ActionButton(
                    tooltip: 'QR-код резюме',
                    icon: Icons.qr_code_2,
                    onPressed: () => _showQr(context),
                  ),
                ],
              ),
              body: LayoutBuilder(
                builder:
                    (context, constraints) => Padding(
                      padding: EdgeInsets.only(
                        top: constraints.maxWidth < 1120 ? 144 : 0,
                      ),
                      child: const MyHomePage(title: 'Resume Home Page'),
                    ),
              ),
            ),
      ),
    );
  }

  Future<void> _exportPdfWithContext(BuildContext context) async {
    if (_exporting) return;
    setState(() => _exporting = true);
    try {
      await exportResumePdf();
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Не удалось создать PDF. Попробуйте ещё раз.'),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _exporting = false);
    }
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.tooltip,
    required this.icon,
    required this.onPressed,
  });
  final String tooltip;
  final IconData icon;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return FloatingActionButton.small(
      heroTag: tooltip,
      tooltip: tooltip,
      onPressed: onPressed,
      backgroundColor: scheme.surfaceContainer,
      foregroundColor: scheme.primary,
      shape: const CircleBorder(),
      child: Icon(icon),
    );
  }
}

class _TopRightActionLocation extends FloatingActionButtonLocation {
  const _TopRightActionLocation();

  @override
  Offset getOffset(ScaffoldPrelayoutGeometry geometry) {
    return Offset(
      geometry.scaffoldSize.width -
          geometry.floatingActionButtonSize.width -
          geometry.minInsets.right -
          16,
      geometry.minInsets.top + 16,
    );
  }
}
