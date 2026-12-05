/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the   
 * root of this project in the file: license.md   
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/ai/home/widget.dart';  
import 'package:flutter/widgets.dart';

void main() {  
  group('AI Home Widget', () {  
    test('renders correctly', () {  
      /// Verifies that the AI Home Widget renders without throwing an exception.  
      expect(() => AIHomeWidget(), returnsNormally);  
    });  
    
    test('contains expected child widgets', () {  
      /// Verifies that the AI Home Widget contains the expected child widgets.  
      final widget = AIHomeWidget();  
      expect(find.byType(Container), findsOneWidget);  
      expect(find.text('Welcome to AI Home'), findsOneWidget);  
    });  
    
    test('displays error message when data is null', () {  
      /// Verifies that the AI Home Widget displays an error message when data is null.  
      final widget = AIHomeWidget(data: null);  
      expect(find.text('Error loading data'), findsOneWidget);  
    });  
    
    test('displays data correctly when provided', () {  
      /// Verifies that the AI Home Widget displays the provided data correctly.  
      final widget = AIHomeWidget(data: 'Sample Data');  
      expect(find.text('Sample Data'), findsOneWidget);  
    });  
  });  
}
