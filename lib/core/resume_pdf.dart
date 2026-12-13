import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../features/home/data/resume_data.dart';

Future<void> exportResumePdf() async {
  final regular = pw.Font.ttf(
    await rootBundle.load(
      'assets/fonts/LiberationSerif/LiberationSerif-Regular.ttf',
    ),
  );
  final bold = pw.Font.ttf(
    await rootBundle.load(
      'assets/fonts/LiberationSerif/LiberationSerif-Bold.ttf',
    ),
  );
  final doc = pw.Document(
    theme: pw.ThemeData.withFont(base: regular, bold: bold),
  );
  final date = DateFormat('MM.yyyy', 'ru');
  String period(DateTime start, DateTime? end) =>
      '${date.format(start)} — ${end == null ? 'настоящее время' : date.format(end)}';
  pw.Widget section(String title) => pw.Padding(
    padding: const pw.EdgeInsets.only(top: 16, bottom: 6),
    child: pw.Text(
      title,
      style: pw.TextStyle(font: bold, fontSize: 15, color: PdfColors.blue800),
    ),
  );
  pw.Widget paragraph(String text) => pw.Padding(
    padding: const pw.EdgeInsets.only(bottom: 6),
    child: pw.Text(text, style: const pw.TextStyle(fontSize: 11)),
  );
  doc.addPage(
    pw.MultiPage(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.all(40),
      build:
          (_) => [
            pw.Text(
              ResumeData.name.replaceAll('\n', ' '),
              style: pw.TextStyle(font: bold, fontSize: 22),
            ),
            paragraph(ResumeData.job),
            section('Контакты'),
            for (final contact in ResumeData.contacts) paragraph(contact.text),
            section('Навыки'),
            for (final skill in ResumeData.skills.entries)
              paragraph('${skill.key}: ${skill.value.join(', ')}'),
            section('Языки'),
            for (final language in ResumeData.languages)
              paragraph('${language.name} — ${language.levelLabel}'),
            if (ResumeData.works.isNotEmpty) section('Опыт работы'),
            for (final work in ResumeData.works) ...[
              paragraph(
                '${period(work.startDate, work.endDate)}\n${work.position} — ${work.company.name}\n${work.description}',
              ),
            ],
            if (ResumeData.study.isNotEmpty) section('Образование'),
            for (final study in ResumeData.study)
              paragraph(
                '${study.universityName} (${study.startDate.year} — ${study.endDate?.year.toString() ?? 'н. в.'})\n${study.program} — ${study.degree}',
              ),
            if (ResumeData.courses.isNotEmpty) section('Курсы'),
            for (final course in ResumeData.courses)
              paragraph(
                '${course.name} — ${course.provider} (${course.startYear} — ${course.endYear?.toString() ?? 'н. в.'})',
              ),
            if (ResumeData.projects.isNotEmpty) section('Проекты'),
            for (final project in ResumeData.projects) ...[
              pw.Text(
                project.name,
                style: pw.TextStyle(font: bold, fontSize: 12),
              ),
              paragraph(
                '${project.description}\n${project.stack.join(' · ')}${project.url == null ? '' : '\n${project.url}'}',
              ),
            ],
          ],
    ),
  );
  await Printing.sharePdf(bytes: await doc.save(), filename: 'resume.pdf');
}
