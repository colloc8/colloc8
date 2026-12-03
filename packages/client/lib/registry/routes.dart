/*
 * Copyright (C) 2026 [The Organisation]
 * This file is subject to the license agreement found in the
 * root of this project in the file: license.md
 */

import 'package:core/models/routes.dart';
import 'package:core/registry/routes.dart';

import '../apps/browser/app/browser.dart';
import '../apps/documents/app/documents.dart';
import '../apps/email/app/email.dart';
import '../apps/news/app/news.dart';
import '../apps/notes/app/notes.dart';
import '../apps/notes/notes_route.dart';
import '../apps/podcasts/app/podcasts.dart';
import '../apps/qr/app/qr.dart';
import '../apps/support/app/support.dart';
import '../apps/weather/app/weather.dart';

void registerClientRoutes() {
  // 1. Register Flutter MaterialApp UI routes
  registerRoutes({
    '/browser': (context) => const Browser(),
    '/documents': (context) => const Documents(),
    '/email': (context) => const Email(),
    '/news': (context) => const News(),
    '/notes': (context) => const Notes(),
    '/podcasts': (context) => const Podcasts(),
    '/qr': (context) => const Qr(),
    '/support': (context) => const Support(),
    '/weather': (context) => const Weather(),
  });

  // 2. Register backend API routes
  registerApiRoutes([
    NotesRoute.route,
  ]);
}
