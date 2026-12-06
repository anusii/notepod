/// Host widgets from packages still built on package:flutter/material.
///
// Time-stamp: <Monday 2026-12-07 09:00:00 +1100 Graham Williams>
///
/// Copyright (C) 2026, Software Innovation Institute, ANU
///
/// Licensed under the GNU General Public License, Version 3

library;

import 'package:material_ui/material_ui.dart';

/// Wrap [child] so widgets from packages not yet migrated to material_ui
/// (markdown_toolbar, markdown_widget) find the app's theme and the
/// legacy MaterialLocalizations. Without it markdown_toolbar's heading
/// DropdownButton asserts "No MaterialLocalizations found".

Widget legacyMaterial(Widget child) {
  // 20261207 gjw The bridge is deprecated as a temporary migration aid.
  // Remove this helper once markdown_toolbar and markdown_widget import
  // material_ui.

  // ignore: deprecated_member_use
  return MaterialUiCompatibilityBridge(child: child);
}
