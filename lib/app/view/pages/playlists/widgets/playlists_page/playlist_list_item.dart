import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../common/widgets/custom_text.dart';
import '../../../../../core/extensions/navigatorx.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/typography/app_font_sizes.dart';
import '../../playlist_view_page.dart';

class PlaylistListItem extends StatelessWidget {
  const PlaylistListItem({super.key, required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    final playlistNumber = index + 1;
    final playlistTitle = 'Playlist $playlistNumber';

    return Card(
      color: AppColors.tile,

      margin: const EdgeInsets.only(bottom: 10),

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),

      child: ListTile(
        onTap: () => context.goto(PlaylistViewPage(playlistTitle: playlistTitle)),

        leading: CircleAvatar(
          backgroundColor: AppColors.accent.withValues(alpha: 0.18),
          child: const Icon(Icons.queue_music_rounded, color: AppColors.accent),
        ),

        title: CustomText(
          playlistTitle,
          AppColors.title,
          fontFamily: GoogleFonts.poppins,
          fontSize: AppFontSizes.medium,
          fontWeight: FontWeight.w600,
        ),

        trailing: const Icon(Icons.chevron_right, color: AppColors.subtitle),
      ),
    );
  }
}
