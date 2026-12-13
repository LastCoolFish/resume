import 'package:flutter/widgets.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../domain/models/CompanyInfoEntity.dart';
import '../domain/models/CourseEntity.dart';
import '../domain/models/LanguageEntity.dart';
import '../domain/models/ProjectEntity.dart';
import '../domain/models/StudyEntity.dart';
import '../domain/models/WorkExperienceEntity.dart';

typedef ContactItem = ({IconData icon, String text, String? url});

/// Все данные резюме в одном месте.
/// Часть записей — заглушки, замените их своими.
class ResumeData {
  static const String name = "Рыбалкин Богдан\nАлександрович";
  static const String job = "Python-разработчик";
  static const String photoAsset = "assets/images/profile.png";

  static const List<ContactItem> contacts = [
    (icon: Symbols.place, text: "г. Москва", url: null),
    (icon: Symbols.captive_portal, text: "rybalk.in", url: "https://rybalk.in"),
    (icon: Symbols.send, text: "@IT_Fish", url: "https://t.me/IT_Fish"),
    (
      icon: Symbols.mail,
      text: "br3027645@gmail.com",
      url: "mailto:br3027645@gmail.com",
    ),
  ];

  static const Map<String, List<String>> skills = {
    'Python': [
      'SQLAlchemy',
      'FastAPI',
      'Pydantic',
      'Pandas',
      'asyncio',
      'PyQt',
      'Selenium',
    ],
    'SQL/Базы данных': [
      'PostgreSQL',
      'SQL',
      'Alembic',
      'asyncpg',
      'Бэкапы PostgreSQL',
    ],
    'Flutter / Dart': ['Dio', 'get_it', 'Clean Architecture', 'Equatable'],
    'REST API': ['Фильтрация', 'Пагинация', 'JWT', 'OpenAPI / Swagger'],
    'Анализ данных': ['scikit-learn', 'TF-IDF', 'Рекомендательные системы'],
    'Парсинг': ['httpx', 'BeautifulSoup', 'Playwright', 'APScheduler'],
    'Деплой и CI/CD': ['Docker', 'Docker Compose', 'GitHub Actions', 'SSH'],
  };

  static const List<LanguageEntity> languages = [
    LanguageEntity(name: "Русский", levelLabel: "родной", level: 5),
    LanguageEntity(name: "Английский", levelLabel: "B1", level: 3),
  ];

  static final List<WorkExperienceEntity> works = [
    WorkExperienceEntity(
      position: "Дата-аналитик",
      company: const CompanyInfoEntity(name: "ООО «Классрум»"),
      startDate: DateTime(2025, 9, 1),
      description:
          "- Разработал модель составления расписания занятий для учебных "
          "групп с учётом их учебных планов и количества часов по дисциплинам.\n"
          "- Разработал модуль поиска накладок в готовом расписании: "
          "пересечений занятий у групп и двойного бронирования аудиторий.\n"
          "- Подготавливал данные учебных планов для модели и проверял "
          "полноту сведений о дисциплинах и учебной нагрузке.\n"
          "- Анализировал загрузку аудиторий и выявлял свободные "
          "временные интервалы для переноса занятий.",
    ),
  ];

  static final List<StudyEntity> study = [
    StudyEntity(
      universityName: "РГАУ-МСХА им. К. А. Тимирязева",
      degree: "Бакалавр",
      fieldName: "Большие данные и машинное обучение",
      startDate: DateTime(2024),
    ),
  ];

  static const List<CourseEntity> courses = [];

  static const List<ProjectEntity> projects = [
    ProjectEntity(
      name: "Find Job API",
      description:
          "Бэкенд агрегатора вакансий и заказов с hh, Habr, Kwork и FL.ru. "
          "REST API с фильтрами, сортировкой, пагинацией, авторизацией по токенам "
          "и аналитикой: топ навыков и компаний, просмотры, CTR. Три слоя "
          "(роутеры, репозитории, схемы), общая логика вынесена в BaseRepository.",
      stack: [
        "Python",
        "FastAPI",
        "SQLAlchemy",
        "PostgreSQL",
        "Alembic",
        "Docker",
        "GitHub Actions",
      ],
      url: "https://github.com/LastCoolFish/find_job_API",
    ),
    ProjectEntity(
      name: "Find Job Parser",
      description:
          "Сервис сбора данных для Find Job: парсит вакансии (hh, Habr) и "
          "заказы (Kwork, FL.ru) и сохраняет их в PostgreSQL. Запускается по "
          "расписанию каждые 30 минут, у каждого источника свой скрапер.",
      stack: [
        "Python",
        "asyncio",
        "APScheduler",
        "httpx",
        "BeautifulSoup",
        "Playwright",
        "PostgreSQL",
        "Docker",
      ],
      url: "https://github.com/LastCoolFish/find_job_parser",
    ),
    ProjectEntity(
      name: "Find Job App",
      description:
          "Flutter-клиент для Find Job: вакансии, заказы, профиль и настройки "
          "поверх REST API. Clean Architecture (feature-first: domain, data, "
          "presentation), внедрение зависимостей через get_it.",
      stack: ["Flutter", "Dart", "Clean Architecture", "Dio", "get_it"],
      url: "https://github.com/LastCoolFish/find_job_app",
    ),
  ];
}
