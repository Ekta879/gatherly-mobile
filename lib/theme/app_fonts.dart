import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class AppFonts {
  const AppFonts._();

  static String get family => GoogleFonts.poppins().fontFamily ?? 'Poppins';

  static TextTheme poppinsTextTheme(TextTheme base) {
    return GoogleFonts.poppinsTextTheme(base);
  }
}
