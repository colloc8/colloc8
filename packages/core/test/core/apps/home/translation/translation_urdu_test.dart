/*
 * Copyright (C) 2026 [The Organisation]
 * This file is subject to the license agreement found in the
 * root of this project in the file: license.md
 */

import 'package:flutter_test/flutter_test.dart';
import 'package:core/core/apps/home/translation/translation_urdu.dart';
import 'package:core/apps/home/translation/translation_urdu.dart';
import 'package:core/core/apps/home/translation/translation_urdu.dart';

void main() {
  group('TranslationUrdu', () {
    test('urdu map contains expected keys and values', () {
      /// Verifies that the urdu map has the expected structure.
      expect(TranslationUrdu.urdu.containsKey("type"), isTrue);
      expect(TranslationUrdu.urdu["type"], equals("translation"));
      expect(TranslationUrdu.urdu.containsKey("machine_name"), isTrue);
      expect(TranslationUrdu.urdu["machine_name"], equals("urdu"));
      expect(TranslationUrdu.urdu.containsKey("home"), isTrue);
      expect(TranslationUrdu.urdu["home"] is Map<String, dynamic>, isTrue);
      expect(TranslationUrdu.urdu["home"].containsKey("menu_item"), isTrue);
      expect(TranslationUrdu.urdu["home"]["menu_item"], equals("ہوم"));
      expect(TranslationUrdu.urdu["home"].containsKey("title"), isTrue);
      expect(TranslationUrdu.urdu["home"]["title"], equals("ہوم"));
    });
  });
}
