import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../common/widgets/custom_text.dart';
import '../theme/app_colors.dart';

extension SnackbarX on BuildContext {
  void showSnackbarSuccess(String message) {
    _showSnackbar(message, AppColors.accent);
  }

  void showSnackbarFailure(String message) {
    _showSnackbar(message, AppColors.tile);
  }

  void _showSnackbar(String message, Color backgroundColor) {
    ScaffoldMessenger.of(this)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: CustomText(
            message,
            AppColors.title,
            fontFamily: GoogleFonts.poppins,
          ),
          backgroundColor: backgroundColor,
        ),
      );
  }
}
