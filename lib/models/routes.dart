/*
 * Copyright (C) 2026 [The Organisation]
 * This file is subject to the license agreement found in the
 * root of this project in the file: license.md
 */

import 'package:core/registry/routes.dart';

import '../apps/browser/app/browser.dart';
import '../apps/calendar/app/calendar.dart';
import '../apps/documents/app/documents.dart';
import '../apps/email/app/email.dart';
import '../apps/news/app/news.dart';
import '../apps/notes/app/notes.dart';
import '../apps/podcasts/app/podcasts.dart';
import '../apps/qr/app/qr.dart';
import '../apps/support/app/support.dart';

void registerClientRoutes() {
  registerRoutes({
    '/browser': (context) => const Browser(),
    '/calendar': (context) => const Calender(),
    '/documents': (context) => const Documents(),
    '/email': (context) => const Email(),
    '/news': (context) => const News(),
    '/notes': (context) => const Notes(),
    '/podcasts': (context) => const Podcasts(),
    '/qr': (context) => const Qr(),
    '/support': (context) => const Support(),
  });
}
