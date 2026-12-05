/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the   
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/user/user_permissions.dart';
import 'package:core/apps/user/user_permissions.dart';  
import 'package:core/core/apps/user/user_permissions.dart';

void main() {  
  group('UserPermissions', () {  
    test('permissions map is initialized correctly', () {  
      /// Verifies that the permissions map contains the expected structure.  
      expect(UserPermissions.permissions, isMap);  
      expect(UserPermissions.permissions['type'], equals('permissions'));  
      expect(UserPermissions.permissions['machine_name'], equals('permissions'));  
      expect(UserPermissions.permissions['permissions'], isMap);  
      expect(UserPermissions.permissions['permissions']['user'], isMap);  
      expect(UserPermissions.permissions['permissions']['user']['application'], isMap);  
    });  

    test('android permission is set correctly', () {  
      /// Verifies that the android permission is set to false.  
      expect(UserPermissions.permissions['permissions']['user']['application']['android'], isFalse);  
    });  

    test('ios permission is set correctly', () {  
      /// Verifies that the ios permission is set to false.  
      expect(UserPermissions.permissions['permissions']['user']['application']['ios'], isFalse);  
    });  

    test('linux permission is set correctly', () {  
      /// Verifies that the linux permission is set to true.  
      expect(UserPermissions.permissions['permissions']['user']['application']['linux'], isTrue);  
    });  

    test('macos permission is set correctly', () {  
      /// Verifies that the macos permission is set to false.  
      expect(UserPermissions.permissions['permissions']['user']['application']['macos'], isFalse);  
    });  

    test('windows permission is set correctly', () {  
      /// Verifies that the windows permission is set to false.  
      expect(UserPermissions.permissions['permissions']['user']['application']['windows'], isFalse);  
    });  
  });  
}
