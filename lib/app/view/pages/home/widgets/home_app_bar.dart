import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../common/widgets/custom_text.dart';
import '../../../../core/extensions/navigatorx.dart';
import '../../../../core/extensions/snackbarx.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/typography/app_font_sizes.dart';
import '../../favorites/favorites_page.dart';
import '../../playlists/playlists_page.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: CustomText(
        'Musilore',
        AppColors.title,
        fontFamily: GoogleFonts.montserrat,
        fontSize: AppFontSizes.large,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.4,
      ),
      backgroundColor: AppColors.background,
      foregroundColor: AppColors.title,
      elevation: 0,
      actions: [
        PopupMenuButton<String>(
          icon: const Icon(Icons.more_vert),
          color: AppColors.tile,
          style: IconButton.styleFrom(foregroundColor: Colors.white),
          onSelected: (value) {
            if (value == 'Favorites') {
              context.goto(const FavoritesPage());
              return;
            }
            if (value == 'Playlists') {
              context.goto(const PlaylistsPage());
              return;
            }

            context.showSnackbarSuccess('$value selected');
          },
          itemBuilder: (context) => [
            _menuItem('Favorites'),
            _menuItem('Playlists'),
            _menuItem('Settings'),
            _menuItem('About'),
            const PopupMenuDivider(),
            _menuItem('Privacy Policy'),
            _menuItem('Terms of Service'),
          ],
        ),
      ],
    );
  }

  PopupMenuItem<String> _menuItem(String label) {
    return PopupMenuItem(
      value: label,
      child: CustomText(
        label,
        Colors.white,
        fontFamily: GoogleFonts.poppins,
        fontSize: AppFontSizes.medium,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
