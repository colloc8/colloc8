/*
 * Copyright (C) 2026 [The Organisation]
 * This file is subject to the license agreement found in the
 * root of this project in the file: license.md
 */

import 'package:core/registry/menu.dart';

// Apps
import 'package:client/apps/browser/menu/browser_menu_item.dart';
import 'package:client/apps/calendar/menu/calendar_menu_item.dart';
import 'package:client/apps/documents/menu/documents_menu_item.dart';
import 'package:client/apps/email/menu/email_menu_item.dart';
import 'package:client/apps/news/menu/news_menu_item.dart';
import 'package:client/apps/notes/menu/notes_menu_item.dart';
import 'package:client/apps/podcasts/menu/podcasts_menu_item.dart';
import 'package:client/apps/qr/menu/qr_menu_item.dart';

void registerClientMenus() {
  registerMenus({
    'browser': (labels) => BrowserMenuItem(labels: labels),
    'calendar': (labels) => CalendarMenuItem(labels: labels),
    'documents': (labels) => DocumentsMenuItem(labels: labels),
    'email': (labels) => EmailMenuItem(labels: labels),
    'news': (labels) => NewsMenuItem(labels: labels),
    'notes': (labels) => NotesMenuItem(labels: labels),
    'podcast': (labels) => PodcastsMenuItem(labels: labels),
    'qr': (labels) => QrMenuItem(labels: labels),
  });
}
