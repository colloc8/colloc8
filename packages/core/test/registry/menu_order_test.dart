/*
 * Copyright (C) 2026 [The Organisation]
 * This file is subject to the license agreement found in the
 * root of this project in the file: license.md
 */

import 'package:flutter_test/flutter_test.dart';

void main() {
  group('registry/menu_order', () {
    test('setMenuOrder updates menuOrder with provided list', () {
      /// Verifies that setMenuOrder correctly updates the menuOrder list.
      final initialOrder = ['home', 'ai'];
      setMenuOrder(initialOrder);
      expect(menuOrder, equals(initialOrder));

      /// Verifies that setMenuOrder can replace the existing order.
      final newOrder = ['sync', 'test_item'];
      setMenuOrder(newOrder);
      expect(menuOrder, equals(newOrder));
    });
  });
}
