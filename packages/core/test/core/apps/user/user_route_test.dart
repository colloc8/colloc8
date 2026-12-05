/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the  
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/user/user_route.dart';  

void main() {  
  group('UserRoute', () {  
    test('route contains expected authentication key', () {  
      /// Verifies that the route map contains the expected "authentication" key.  
      expect(UserRoute.route.containsKey('authentication'), isTrue);  
    });  
    
    test('route value for "authentication" is correct', () {  
      /// Verifies that the value associated with "authentication" key is as expected.  
      expect(UserRoute.route['authentication'], '/api/auth');  
    });  
  });  
}
