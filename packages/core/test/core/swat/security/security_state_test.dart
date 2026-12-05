/* 
 * Copyright (C) 2026 [The Organisation] 
 * This file is subject to the license agreement found in the  
 * root of this project in the file: license.md  
 */ 

import 'package:test/test.dart';

void main() {
  group('security_state', () {
    test('SecuritySecure is a SecurityState', () {
      /// Verifies that SecuritySecure is an instance of SecurityState.
      expect(SecuritySecure(), isA<SecurityState>());
    });

    test('SecurityLockdownInitiated is a SecurityState and includes timestamp', () {
      /// Verifies that SecurityLockdownInitiated is an instance of SecurityState and contains a timestamp.
      final state = SecurityLockdownInitiated();
      expect(state, isA<SecurityState>());
      expect(state.timestamp, isNotNull);
    });

    test('SecurityCompromised is a SecurityState and includes breach reason', () {
      /// Verifies that SecurityCompromised is an instance of SecurityState and contains a breach reason.
      final state = SecurityCompromised('Unauthorized access detected');
      expect(state, isA<SecurityState>());
      expect(state.breachReason, 'Unauthorized access detected');
    });
  });
}
