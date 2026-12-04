/*
 * Copyright (C) 2026 [The Organisation]
 * This file is subject to the license agreement found in the
 * root of this project in the file: license.md
 */

// ============================================================================
// CORE SYSTEM APPS (Shared across client & corp)
// ============================================================================

// AI
export 'core/apps/ai/ai_permissions.dart';
export 'core/apps/ai/ai_settings.dart';
export 'core/apps/ai/app/ai.dart';
export 'core/apps/ai/global/ai_chat.dart';
export 'core/apps/ai/home/widget.dart';
export 'core/apps/ai/menu/ai_menu_item.dart';
export 'core/apps/ai/translation/ai.dart';

// Home
export 'core/apps/home/app/home.dart';
export 'core/apps/home/home_permissions.dart';
export 'core/apps/home/home/widget.dart';
export 'core/apps/home/menu/home_menu_item.dart';
export 'core/apps/home/translation/home.dart';

// Menu
export 'core/apps/menu/translation/menu.dart';

// Stats
export 'core/apps/stats/app/stats.dart';
export 'core/apps/stats/home/widget.dart';
export 'core/apps/stats/menu/stats_menu_item.dart';
export 'core/apps/stats/stats_permissions.dart';
export 'core/apps/stats/translation/stats.dart';

// Sync
export 'core/apps/sync/app/sync.dart';
export 'core/apps/sync/home/widget.dart';
export 'core/apps/sync/menu/sync_menu_item.dart';
export 'core/apps/sync/sync_permissions.dart';
export 'core/apps/sync/translation/sync.dart';

// Terms
export 'core/apps/terms/app/terms.dart';
export 'core/apps/terms/home/widget.dart';
export 'core/apps/terms/menu/terms_menu_item.dart';
export 'core/apps/terms/terms_permissions.dart';
export 'core/apps/terms/translation/terms.dart';

// User
export 'core/apps/user/app/user.dart';
export 'core/apps/user/home/widget.dart';
export 'core/apps/user/menu/login_menu_item.dart';
export 'core/apps/user/menu/user_menu_item.dart';
export 'core/apps/user/settings/developer.dart';
export 'core/apps/user/settings/directories.dart';
export 'core/apps/user/settings/id.dart';
export 'core/apps/user/settings/language.dart';
export 'core/apps/user/theme/developer.dart';
export 'core/apps/user/translation/user.dart';
export 'core/apps/user/user_ai.dart';
export 'core/apps/user/user_permissions.dart';
export 'core/apps/user/user_route.dart';
export 'core/apps/user/user_settings.dart';

// ============================================================================
// CORE INFRASTRUCTURE, LAYOUT & THEMES
// ============================================================================

// Error, Interfaces, Network & Utilities
export 'core/error/fail_safe.dart';
export 'core/interfaces/ai_app_interface.dart';
export 'core/network/pipe_proxy.dart';
export 'core/utility/format_and_print.dart';

// SWAT (Network, Security, State)
export 'core/swat/network/network_bloc.dart';
export 'core/swat/security/security_bloc.dart';
export 'core/swat/swat/swat_bloc.dart';
export 'core/swat/swat/swat_event.dart';
export 'core/swat/swat/swat_state.dart';

// Themes & Layout Widgets
export 'core/themes/theme_dark.dart';
export 'core/themes/theme_default.dart';
export 'layout/theme.dart';
export 'layout/widgets/access_denied.dart';
export 'layout/widgets/app_category_input.dart';
export 'layout/widgets/app_content_area.dart';
export 'layout/widgets/app_directory_tile.dart';
export 'layout/widgets/app_menu.dart';
export 'layout/widgets/app_menu_item.dart';
export 'layout/widgets/app_menu_item_styled.dart';
export 'layout/widgets/app_workflow_input.dart';
export 'layout/widgets/tree_sidebar/app_file_tree_sidebar.dart';

// ============================================================================
// MODELS & REGISTRIES
// ============================================================================

// Models
export 'models/ai_commands.dart';
export 'models/app.dart';
export 'models/app/app_global.dart';
export 'models/app/app_init.dart';
export 'models/app/app_local.dart';
export 'models/app/app_sync.dart';
export 'models/global_config.dart';
export 'models/global_resources.dart';
export 'models/keybindings.dart';
export 'models/permissions.dart';
export 'models/settings.dart';
export 'models/themes.dart';
export 'models/translations.dart';

// Registries
export 'registry/activeconfiguration.dart';
export 'registry/ai.dart' hide Ai;
export 'registry/app.dart' hide Ai;
export 'registry/configuration.dart';
export 'registry/data.dart';
export 'registry/keybindings.dart';
export 'registry/logging.dart';
export 'registry/menu.dart';
export 'registry/menu_order.dart';
export 'registry/routes.dart';
export 'models/routes.dart';
