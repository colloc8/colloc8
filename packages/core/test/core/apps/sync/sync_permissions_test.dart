/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the  
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/sync/sync_permissions.dart';  

void main() {  
  group('SyncPermissions', () {  
    test('permissions map contains expected keys and values', () {  
      /// Verifies that the permissions map has the correct structure and values.  
      expect(SyncPermissions.permissions, isMap);  
      expect(SyncPermissions.permissions['type'], equals('permissions'));  
      expect(SyncPermissions.permissions['machine_name'], equals('permissions'));  
      expect(SyncPermissions.permissions['permissions'], isMap);  
      expect(SyncPermissions.permissions['permissions']['sync'], isMap);  
      expect(SyncPermissions.permissions['permissions']['sync']['application'], isMap);  
      expect(SyncPermissions.permissions['permissions']['sync']['application']['android'], isFalse);  
      expect(SyncPermissions.permissions['permissions']['sync']['application']['ios'], isFalse);  
      expect(SyncPermissions.permissions['permissions']['sync']['application']['linux'], isTrue);  
      expect(SyncPermissions.permissions['permissions']['sync']['application']['macos'], isFalse);  
      expect(SyncPermissions.permissions['permissions']['sync']['application']['windows'], isFalse);  
    });  
  });  
}
