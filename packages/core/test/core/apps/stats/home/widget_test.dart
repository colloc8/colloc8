/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the   
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/stats/home/widget.dart';  
import 'package:flutter/widgets.dart';

void main() {  
  group('home widget', () {  
    test('HomeWidget builds successfully', () {  
      /// Verifies that HomeWidget can be built without throwing an exception.  
      expect(() => HomeWidget(), returnsNormally);  
    });  
    
    test('HomeWidget displays a title', () {  
      /// Verifies that HomeWidget displays the expected title.  
      final widget = HomeWidget();  
      expect(find.text('Stats Home'), findsOneWidget);  
    });
  });  
}
