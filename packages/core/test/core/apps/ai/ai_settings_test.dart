/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the  
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/ai/ai_settings.dart';  

void main() {  
  group('AISettings', () {  
    test('ai map contains expected keys', () {  
      /// Verifies that the ai map contains the expected keys.  
      expect(AISettings.ai.containsKey('type'), isTrue);  
      expect(AISettings.ai.containsKey('machine_name'), isTrue);  
      expect(AISettings.ai.containsKey('global'), isTrue);  
      expect(AISettings.ai.containsKey('local'), isTrue);  
      expect(AISettings.ai.containsKey('sync'), isTrue);  
    });  

    test('ai map has correct type value', () {  
      /// Verifies that the 'type' key in ai map has the correct value.  
      expect(AISettings.ai['type'], equals('settings'));  
    });  

    test('ai map has correct machine_name value', () {  
      /// Verifies that the 'machine_name' key in ai map has the correct value.  
      expect(AISettings.ai['machine_name'], equals('ai'));  
    });  

    test('ai map has empty global, local, and sync maps', () {  
      /// Verifies that the 'global', 'local', and 'sync' keys in ai map are empty maps.  
      expect(AISettings.ai['global'], isEmpty);  
      expect(AISettings.ai['local'], isEmpty);  
      expect(AISettings.ai['sync'], isEmpty);  
    });  
  });  
}
