/*
 * Copyright (C) 2026 [The Organisation]
 * This file is subject to the license agreement found in the
 * root of this project in the file: license.md
 */

import 'package:core/models/permissions.dart';

import '../apps/browser/browser_permissions.dart';
import '../apps/calendar/calendar_permissions.dart';
import '../apps/documents/documents_permissions.dart';
import '../apps/email/email_permissions.dart';
import '../apps/news/news_permissions.dart';
import '../apps/notes/notes_permissions.dart';
import '../apps/podcasts/podcasts_permissions.dart';
import '../apps/qr/qr_permissions.dart';
import '../apps/support/support_permissions.dart';
import '../apps/weather/weather_permissions.dart';

Map<String, Map<String, dynamic>> get clientPermissions => {
  'browser': BrowserPermissions.permissions,
  'calendar': CalendarPermissions.permissions,
  'documents': DocumentsPermissions.permissions,
  'email': EmailPermissions.permissions,
  'news': NewsPermissions.permissions,
  'notes': NotesPermissions.permissions,
  'podcasts': PodcastsPermissions.permissions,
  'qr': QrPermissions.permissions,
  'support': SupportPermissions.permissions,
  'weather': WeatherPermissions.permissions,
};
void registerClientPermissions() {
  permissionsRegistry.addAll(clientPermissions);
}
