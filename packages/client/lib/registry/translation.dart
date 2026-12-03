/*
 * Copyright (C) 2026 [The Organisation]
 * This file is subject to the license agreement found in the
 * root of this project in the file: license.md
 */

import 'package:core/models/translations.dart';

import '../apps/browser/translation/browser.dart';
import '../apps/calendar/translation/calendar.dart';
import '../apps/documents/translation/documents.dart';
import '../apps/email/translation/email.dart';
import '../apps/news/translation/news.dart';
import '../apps/notes/translation/notes.dart';
import '../apps/podcasts/translation/podcasts.dart';
import '../apps/qr/translation/qr.dart';
import '../apps/support/translation/support.dart';
import '../apps/weather/translation/weather.dart';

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
    languagesWeatherRegistry,
  ]);
}
