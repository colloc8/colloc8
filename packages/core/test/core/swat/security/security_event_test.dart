/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the   
 * root of this project in the file: license.md  
 */  

import 'package:test/test.dart';  

void main() {  
  group('core/swat/security/security_event', () {  
    test('SuspiciousActivityDetected has a reason property', () {  
      /// Verifies that SuspiciousActivityDetected has a non-nullable reason property.  
      final event = SuspiciousActivityDetected(reason: 'Test Reason');  
      expect(event.reason, 'Test Reason');  
    });  

    test('AuthenticationThresholdExceeded has an attempts property', () {  
      /// Verifies that AuthenticationThresholdExceeded has a non-nullable attempts property.  
      final event = AuthenticationThresholdExceeded(attempts: 5);  
      expect(event.attempts, 5);  
    });  

    test('SecurityResetRequested does not have any properties', () {  
      /// Verifies that SecurityResetRequested does not have any additional properties.  
      final event = SecurityResetRequested();  
      expect(event.props.isEmpty, isTrue);  
    });  
  });  
}
