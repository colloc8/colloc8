/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the  
 * root of this project in the file: license.md  
 */  

import 'package:test/test.dart';  

void main() {  
  group('lib/core/swat/network/network_event.dart', () {  
    test('CheckConnectivityEvent has no props', () {  
      /// Verifies that CheckConnectivityEvent has an empty props list.  
      final event = CheckConnectivityEvent();  
      expect(event.props, isEmpty);  
    });  

    test('ReportLatencyEvent has a non-empty props list', () {  
      /// Verifies that ReportLatencyEvent contains the latency in its props list.  
      final latency = Duration(seconds: 100);  
      final event = ReportLatencyEvent(latency);  
      expect(event.props, [latency]);  
    });  
  });  
}
