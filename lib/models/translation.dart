/*
 * Copyright (C) 2026 [The Organisation]
 * This file is subject to the license agreement found in the
 * root of this project in the file: license.md
 */

import 'package:core/models/translations.dart'; // adjust path if named differently

// Apps
import 'package:client/apps/browser/translation/browser.dart';
import 'package:client/apps/calendar/translation/calendar.dart';
import 'package:client/apps/documents/translation/documents.dart';
import 'package:client/apps/email/translation/email.dart';
import 'package:client/apps/news/translation/news.dart';
import 'package:client/apps/notes/translation/notes.dart';
import 'package:client/apps/podcasts/translation/podcasts.dart';
import 'package:client/apps/qr/translation/qr.dart';
import 'package:client/apps/support/translation/support.dart';

void registerClientLanguages() {
  registerLanguages([
    languagesBrowserRegistry,
    languagesCalendarRegistry,
    languagesDocumentsRegistry,
    languagesEmailRegistry,
    languagesNewsRegistry,
    languagesNotesRegistry,
    languagesPodcastsRegistry,
    languagesQrRegistry,
    languagesSupportRegistry,
  ]);
}
