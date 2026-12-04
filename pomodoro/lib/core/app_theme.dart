import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color lacivert = Color(0xff1A1138);
  static const Color mor = Color(0xff3B1E54);
  static const Color pembe = Color(0xffD96B70);
  static const Color geceMavisi = Color(0xff132238);
  static const Color turkuaz = Color(0xff4CA69E);
  static const Color kartDolgu = Color(0x1AFFFFFF);
  static const Color kartCerceve = Color(0x26FFFFFF);

  static const LinearGradient butonGradyani = LinearGradient(
    colors: [Color(0xFFA770EF), Color(0xFFFDB99B)],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );
}

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData.dark().copyWith(
      scaffoldBackgroundColor: AppColors.lacivert,
      textTheme: GoogleFonts.manropeTextTheme(ThemeData.dark().textTheme),
    );
  }
}
