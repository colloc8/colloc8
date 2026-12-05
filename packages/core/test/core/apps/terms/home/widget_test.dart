/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the   
 * root of this project in the file: license.md  
 */  

import 'package:flutter/material.dart';  
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';  
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/terms/home/widget.dart';  
import 'package:flutter/widgets.dart';

void main() {  
  group('terms/home widget', () {  
    test('renders correctly', () {  
      /// Verifies that the TermsHomeWidget renders without throwing an exception.  
      expect(() => buildAndCheckTermsHomeWidget(), returnsNormally);  
    });  
    
    test('displays terms and conditions text', () {  
      /// Verifies that the widget displays the expected text for terms and conditions.  
      final widget = buildAndCheckTermsHomeWidget();  
      expect(find.text('Terms and Conditions'), findsOneWidget);  
    });
    
    test('navigates to privacy policy on tap', () async {  
      /// Verifies that tapping on the privacy policy link navigates to the correct route.  
      final tester = await buildAndCheckTermsHomeWidget();  
      await tester.tap(find.text('Privacy Policy'));  
      expect(tester.currentRoute.name, '/privacy-policy');  
    });
  });  

  Widget buildAndCheckTermsHomeWidget() {  
    return MaterialApp(  
      home: Scaffold(  
        body: TermsHomeWidget(),  
      ),  
    );  
  }  
}
