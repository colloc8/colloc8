/*
 * Copyright (C) 2026 [The Organisation]
 * This file is subject to the license agreement found in the
 * root of this project in the file: license.md
 */

// Core (adjust path to match where your core permissions file lives)
import 'package:core/models/permissions.dart' as core_permissions;

// Apps
import 'package:client/apps/browser/browser_permissions.dart';
import 'package:client/apps/calendar/calendar_permissions.dart';
import 'package:client/apps/documents/documents_permissions.dart';
import 'package:client/apps/email/email_permissions.dart';
import 'package:client/apps/news/news_permissions.dart';
import 'package:client/apps/notes/notes_permissions.dart';
import 'package:client/apps/podcasts/podcasts_permissions.dart';
import 'package:client/apps/qr/qr_permissions.dart';
import 'package:client/apps/support/support_permissions.dart';

final Map<String, Map<String, dynamic>> permissionsRegistry = {
  ...core_permissions.permissionsRegistry,
  "browser": BrowserPermissions.permissions,
  "calendar": CalendarPermissions.permissions,
  "documents": DocumentsPermissions.permissions,
  "email": EmailPermissions.permissions,
  "news": NewsPermissions.permissions,
  "notes": NotesPermissions.permissions,
  "podcast": PodcastsPermissions.permissions,
  "qr": QrPermissions.permissions,
  "support": SupportPermissions.permissions,
};

Map<String, dynamic> get buildPermissions {
  final Map<String, dynamic> merged = {};

  permissionsRegistry.forEach((key, map) {
    final Map<String, dynamic> innerPermissions = map['permissions'] ?? {};
    merged.addAll(innerPermissions);
  });

  return merged;
}
