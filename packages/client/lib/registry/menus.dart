/*
 * Copyright (C) 2026 [The Organisation]
 * This file is subject to the license agreement found in the
 * root of this project in the file: license.md
 */

import 'package:core/registry/menu.dart';

import '../apps/browser/menu/browser_menu_item.dart';
import '../apps/calendar/menu/calendar_menu_item.dart';
import '../apps/documents/menu/documents_menu_item.dart';
import '../apps/email/menu/email_menu_item.dart';
import '../apps/news/menu/news_menu_item.dart';
import '../apps/notes/menu/notes_menu_item.dart';
import '../apps/podcasts/menu/podcasts_menu_item.dart';
import '../apps/qr/menu/qr_menu_item.dart';
import '../apps/support/menu/support_menu_item.dart';
import '../apps/weather/menu/weather_menu_item.dart';

void registerClientMenus() {
  registerMenus({
    'browser': (labels) => BrowserMenuItem(labels: labels),
    'calendar': (labels) => CalendarMenuItem(labels: labels),
    'documents': (labels) => DocumentsMenuItem(labels: labels),
    'email': (labels) => EmailMenuItem(labels: labels),
    'news': (labels) => NewsMenuItem(labels: labels),
    'notes': (labels) => NotesMenuItem(labels: labels),
    'podcasts': (labels) => PodcastsMenuItem(labels: labels),
    'qr': (labels) => QrMenuItem(labels: labels),
    'support': (labels) => SupportMenuItem(labels: labels),
    'weather': (labels) => WeatherMenuItem(labels: labels),
  });
}
