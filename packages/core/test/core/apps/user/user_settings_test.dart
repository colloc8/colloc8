/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the  
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/user/user_settings.dart';
import 'package:core/apps/user/user_settings.dart';  
import 'package:core/core/apps/user/user_settings.dart';

void main() {  
  group('UserSettings', () {  
    test('user map contains expected keys', () {  
      /// Verifies that the user map has the expected keys.  
      expect(UserSettings.user.containsKey('type'), isTrue);  
      expect(UserSettings.user.containsKey('machine_name'), isTrue);  
      expect(UserSettings.user.containsKey('global'), isTrue);  
      expect(UserSettings.user.containsKey('local'), isTrue);  
    });  

    test('user map local directories contain expected keys', () {  
      /// Verifies that the user map's local directories have the expected keys.  
      final local = UserSettings.user['local'] as Map<String, dynamic>;  
      expect(local.containsKey('directories'), isTrue);  
      final directories = local['directories'] as Map<String, String>;  
      expect(directories.containsKey('documents'), isTrue);  
      expect(directories.containsKey('music'), isTrue);  
      expect(directories.containsKey('pictures'), isTrue);  
      expect(directories.containsKey('videos'), isTrue);  
      expect(directories.containsKey('audio'), isTrue);  
    });  

    test('user map local directories have default values', () {  
      /// Verifies that the user map's local directories have default values.  
      final local = UserSettings.user['local'] as Map<String, dynamic>;  
      final directories = local['directories'] as Map<String, String>;  
      expect(directories['documents'], equals('Not set'));  
      expect(directories['music'], equals('Not set'));  
      expect(directories['pictures'], equals('Not set'));  
      expect(directories['videos'], equals('Not set'));  
      expect(directories['audio'], equals('Not set'));  
    });  
  });  
}
