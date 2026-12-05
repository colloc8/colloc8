/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the  
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/terms/terms_permissions.dart';
import 'package:core/apps/terms/terms_permissions.dart';  
import 'package:core/core/apps/terms/terms_permissions.dart';

void main() {  
  group('TermsPermissions', () {  
    test('permissions map contains expected keys and values', () {  
      /// Verifies that the permissions map has the correct structure and values.  
      expect(TermsPermissions.permissions, isMap);  
      expect(TermsPermissions.permissions['type'], equals('permissions'));  
      expect(TermsPermissions.permissions['machine_name'], equals('permissions'));  
      expect(TermsPermissions.permissions['permissions'], isMap);  
      expect(TermsPermissions.permissions['permissions']['terms'], isMap);  
      expect(TermsPermissions.permissions['permissions']['terms']['application'], isMap);  
      expect(TermsPermissions.permissions['permissions']['terms']['application']['android'], isFalse);  
      expect(TermsPermissions.permissions['permissions']['terms']['application']['ios'], isFalse);  
      expect(TermsPermissions.permissions['permissions']['terms']['application']['linux'], isTrue);  
      expect(TermsPermissions.permissions['permissions']['terms']['application']['macos'], isFalse);  
      expect(TermsPermissions.permissions['permissions']['terms']['application']['windows'], isFalse);  
    });  
  });  
}
