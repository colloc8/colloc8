/*
 * Copyright (C) 2026 [The Organisation]
 * This file is subject to the license agreement found in the
 * root of this project in the file: license.md
 */
import 'package:core/core/apps/ai/ai_permissions.dart';
import 'package:core/core/apps/home/home_permissions.dart';
import 'package:core/core/apps/sync/sync_permissions.dart';
import 'package:core/core/apps/terms/terms_permissions.dart';
import 'package:core/core/apps/user/user_permissions.dart';

final Map<String, Map<String, dynamic>> permissionsRegistry = {
  "ai": AIPermissions.permissions,
  "home": HomePermissions.permissions,
  "sync": SyncPermissions.permissions,
  "terms": TermsPermissions.permissions,
  "user": UserPermissions.permissions,
};

Map<String, dynamic> get buildPermissions {
  final Map<String, dynamic> merged = {};

  permissionsRegistry.forEach((key, map) {
    final Map<String, dynamic> innerPermissions = map['permissions'] ?? {};
    merged.addAll(innerPermissions);
  });

  return merged;
}
