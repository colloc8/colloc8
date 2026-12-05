/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the  
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/home/home_permissions.dart';  

void main() {  
  group('HomePermissions', () {  
    test('permissions map contains expected keys and values', () {  
      /// Verifies that the permissions map has the correct structure and values.  
      expect(HomePermissions.permissions, isA<Map<String, dynamic>>());  
      expect(HomePermissions.permissions['type'], equals('permissions'));  
      expect(HomePermissions.permissions['machine_name'], equals('permissions'));  
      expect(HomePermissions.permissions['permissions'], isA<Map<String, dynamic>>());  
      expect(HomePermissions.permissions['permissions']['home'], isA<Map<String, dynamic>>());  
      expect(HomePermissions.permissions['permissions']['home']['application'], isA<Map<String, dynamic>>());  
      expect(HomePermissions.permissions['permissions']['home']['application']['android'], isFalse);  
      expect(HomePermissions.permissions['permissions']['home']['application']['ios'], isFalse);  
      expect(HomePermissions.permissions['permissions']['home']['application']['linux'], isTrue);  
      expect(HomePermissions.permissions['permissions']['home']['application']['macos'], isFalse);  
      expect(HomePermissions.permissions['permissions']['home']['application']['windows'], isFalse);  
    });  
  });  
}
