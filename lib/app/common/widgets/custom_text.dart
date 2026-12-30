import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

typedef GoogleFontStyle = TextStyle Function({Color? color});

class CustomText extends StatelessWidget {
  const CustomText(
    this.data,
    this.color, {
    this.fontFamily,
    this.fontSize,
    this.fontWeight,
    this.letterSpacing,
    super.key,
  });

  final String data;
  final Color color;
  final GoogleFontStyle? fontFamily;
  final double? fontSize;
  final FontWeight? fontWeight;
  final double? letterSpacing;

  @override
  Widget build(BuildContext context) {
    return Text(
      data,

      style: (fontFamily ?? GoogleFonts.poppins)(color: color).copyWith(
        fontSize: fontSize,
        fontWeight: fontWeight,
        letterSpacing: letterSpacing,
      ),
    );
  }
}
