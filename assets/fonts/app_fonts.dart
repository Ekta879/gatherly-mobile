import 'package:material_ui/material_ui.dart';

class AppFonts {
  const AppFonts._();

  static String get family => 'Poppins';

  static TextTheme poppinsTextTheme(TextTheme base) {
    return base.apply(fontFamily: family);
  }
}
