import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../common/widgets/custom_text.dart';
import '../../../../../core/extensions/navigatorx.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/typography/app_font_sizes.dart';

class PlaylistViewAppBar extends StatelessWidget implements PreferredSizeWidget {
  const PlaylistViewAppBar({super.key, required this.playlistTitle});

  final String playlistTitle;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.background,
      foregroundColor: AppColors.title,
      surfaceTintColor: AppColors.transparent,

      title: CustomText(
        playlistTitle,
        AppColors.title,
        fontFamily: GoogleFonts.montserrat,
        fontSize: AppFontSizes.large,
        fontWeight: FontWeight.w700,
      ),

      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new),
        color: AppColors.white,
        onPressed: context.back,
      ),
    );
  }
}
