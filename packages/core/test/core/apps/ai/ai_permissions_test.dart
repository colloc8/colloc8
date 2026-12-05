/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the   
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/ai/ai_permissions.dart';  

void main() {  
  group('AIPermissions', () {  
    test('permissions map contains expected keys and values', () {  
      /// Verifies that the permissions map has the correct structure.  
      expect(AIPermissions.permissions, isMap);  
      expect(AIPermissions.permissions['type'], equals('permissions'));  
      expect(AIPermissions.permissions['machine_name'], equals('permissions'));  
      expect(AIPermissions.permissions['permissions'], isMap);  
      expect(AIPermissions.permissions['permissions']['ai'], isMap);  
      expect(AIPermissions.permissions['permissions']['ai']['application'], isMap);  
      expect(AIPermissions.permissions['permissions']['ai']['application']['android'], isTrue);  
      expect(AIPermissions.permissions['permissions']['ai']['application']['ios'], isTrue);  
      expect(AIPermissions.permissions['permissions']['ai']['application']['linux'], isTrue);  
      expect(AIPermissions.permissions['permissions']['ai']['application']['macos'], isTrue);  
      expect(AIPermissions.permissions['permissions']['ai']['application']['windows'], isTrue);  
    });  
  });  
}
