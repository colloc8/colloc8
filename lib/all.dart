import './registry/menus.dart';
import './registry/menus_order.dart';
import './registry/routes.dart';
import './registry/permissions.dart';
import './registry/settings_config.dart';
import './registry/translation.dart';

void registerAllConfiguration() {
  registerAllSettings();
  registerAllPermissions();
  registerAllLanguages();
  registerAllMenus();
  registerMenuOrder();
  registerAllRoutes();
}
