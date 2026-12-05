/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the   
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/stats/stats_permissions.dart';  

void main() {  
  group('StatsPermissions', () {  
    test('permissions map contains expected keys and values', () {  
      /// Verifies that the permissions map has the correct structure and values.  
      expect(StatsPermissions.permissions, isMap);  
      expect(StatsPermissions.permissions['type'], equals('permissions'));  
      expect(StatsPermissions.permissions['machine_name'], equals('permissions'));  
      expect(StatsPermissions.permissions['permissions']['terms']['application']['android'], isFalse);  
      expect(StatsPermissions.permissions['permissions']['terms']['application']['ios'], isFalse);  
      expect(StatsPermissions.permissions['permissions']['terms']['application']['linux'], isTrue);  
      expect(StatsPermissions.permissions['permissions']['terms']['application']['macos'], isFalse);  
      expect(StatsPermissions.permissions['permissions']['terms']['application']['windows'], isFalse);  
    });  
  });  
}
