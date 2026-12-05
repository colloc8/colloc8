/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the   
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/user/translation/user.dart';  

void main() {  
  group('languagesUserRegistry', () {  
    test('contains all expected languages', () {  
      /// Verifies that the registry contains all expected language keys.  
      expect(languagesUserRegistry.containsKey('arabic'), isTrue);  
      expect(languagesUserRegistry.containsKey('bengali'), isTrue);  
      expect(languagesUserRegistry.containsKey('english'), isTrue);  
      expect(languagesUserRegistry.containsKey('french'), isTrue);  
      expect(languagesUserRegistry.containsKey('hindi'), isTrue);  
      expect(languagesUserRegistry.containsKey('mandarin'), isTrue);  
      expect(languagesUserRegistry.containsKey('portuguese'), isTrue);  
      expect(languagesUserRegistry.containsKey('russian'), isTrue);  
      expect(languagesUserRegistry.containsKey('spanish'), isTrue);  
      expect(languagesUserRegistry.containsKey('urdu'), isTrue);  
    });  

    test('contains correct translation maps', () {  
      /// Verifies that each language key corresponds to a valid translation map.  
      expect(languagesUserRegistry['arabic'], isA<Map<String, dynamic>>());  
      expect(languagesUserRegistry['bengali'], isA<Map<String, dynamic>>());  
      expect(languagesUserRegistry['english'], isA<Map<String, dynamic>>());  
      expect(languagesUserRegistry['french'], isA<Map<String, dynamic>>());  
      expect(languagesUserRegistry['hindi'], isA<Map<String, dynamic>>());  
      expect(languagesUserRegistry['mandarin'], isA<Map<String, dynamic>>());  
      expect(languagesUserRegistry['portuguese'], isA<Map<String, dynamic>>());  
      expect(languagesUserRegistry['russian'], isA<Map<String, dynamic>>());  
      expect(languagesUserRegistry['spanish'], isA<Map<String, dynamic>>());  
      expect(languagesUserRegistry['urdu'], isA<Map<String, dynamic>>());  
    });  
  });  
}
