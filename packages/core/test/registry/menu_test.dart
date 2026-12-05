/* 
 * Copyright (C) 2026 [The Organisation] 
 * This file is subject to the license agreement found in the 
 * root of this project in the file: license.md 
 */ 

import 'package:flutter_test/flutter_test.dart'; 
import 'package:flutter/widgets.dart';
import 'package:core/registry/menu.dart'; 
import 'package:flutter/widgets.dart';

void main() { 
  group('registry/menu', () { 
    test('menuRegistry is initialized with core entries', () { 
      /// Verifies the registry starts with the expected core keys. 
      expect(menuRegistry.containsKey('home'), isTrue); 
      expect(menuRegistry.containsKey('ai'), isTrue); 
      expect(menuRegistry.containsKey('sync'), isTrue); 
      expect(menuRegistry.containsKey('user'), isTrue); 
      expect(menuRegistry.containsKey('login'), isTrue); 
      expect(menuRegistry.containsKey('terms'), isTrue); 
    }); 

    test('registerMenus merges new entries into menuRegistry', () { 
      /// Verifies that calling registerMenus adds new keys. 
      final before = menuRegistry.length; 
      registerMenus({ 
        'test_item': (labels) => SizedBox(), 
      }); 
      expect(menuRegistry.length, before + 1); 
      expect(menuRegistry.containsKey('test_item'), isTrue); 
    }); 

    test('MenuBuilder returns a Widget when invoked', () { 
      /// Verifies that a registered builder produces a valid Widget. 
      final builder = menuRegistry['home']!; 
      final widget = builder({}); 
      expect(widget, isA<Widget>()); 
    }); 
  }); 
}
