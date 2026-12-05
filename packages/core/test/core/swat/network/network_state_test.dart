/* 
 * Copyright (C) 2026 [The Organisation] 
 * This file is subject to the license agreement found in the  
 * root of this project in the file: license.md  
 */ 

import 'package:test/test.dart';

void main() {
  group('core/swat/network/network_state', () {
    test('NetworkOptimal extends NetworkState and has no props', () {
      /// Verifies that NetworkOptimal is a valid state with no properties.
      final state = NetworkOptimal();
      expect(state, isA<NetworkState>());
      expect(state.props, isEmpty);
    });

    test('NetworkDegraded extends NetworkState and has one prop', () {
      /// Verifies that NetworkDegraded is a valid state with one property.
      final reason = 'Low signal';
      final state = NetworkDegraded(reason);
      expect(state, isA<NetworkState>());
      expect(state.props, [reason]);
    });

    test('NetworkBlackout extends NetworkState and has no props', () {
      /// Verifies that NetworkBlackout is a valid state with no properties.
      final state = NetworkBlackout();
      expect(state, isA<NetworkState>());
      expect(state.props, isEmpty);
    });
  });
}
