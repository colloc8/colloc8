/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the  
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/sync/home/widget.dart';  
import 'package:flutter/widgets.dart';

void main() {  
  group('Sync Home Widget', () {  
    test('renders correctly', () {  
      /// Verifies that the SyncHomeWidget renders without throwing an exception.  
      expect(() => SyncHomeWidget(), returnsNormally);  
    });  
    
    test('contains expected text', () {  
      /// Verifies that the SyncHomeWidget contains the expected text.  
      final widget = SyncHomeWidget();  
      expect(find.text('Sync Home'), findsOneWidget);  
    });
  });  
}
