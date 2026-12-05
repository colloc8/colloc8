/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the   
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/error/fail_safe.dart';  

void main() {  
  group('ClientFailSafe', () {  
    test('isSystemLocked returns false initially', () {  
      /// Verifies that isSystemLocked starts as false.  
      expect(ClientFailSafe.isSystemLocked, isFalse);  
    });  
    
    test('triggerKillSwitch sets _isSystemLocked to true', () {  
      /// Verifies that triggerKillSwitch sets _isSystemLocked to true.  
      ClientFailSafe.triggerKillSwitch(ClientFailure.scrubError, 'Test context');  
      expect(ClientFailSafe.isSystemLocked, isTrue);  
    });  
    
    test('clearLockdown resets _isSystemLocked to false', () {  
      /// Verifies that clearLockdown sets _isSystemLocked to false.  
      ClientFailSafe.clearLockdown();  
      expect(ClientFailSafe.isSystemLocked, isFalse);  
    });  
  });  
}
