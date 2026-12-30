import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../common/widgets/custom_text.dart';
import '../../../../core/extensions/navigatorx.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/typography/app_font_sizes.dart';
import '../../nowplay/nowplay_page.dart';

class SongListItem extends StatelessWidget {
  const SongListItem({super.key, required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    final songNumber = index + 1;
    final songTitle = 'Song $songNumber.mp3';

    return Card(
      color: Colors.transparent,

      margin: const EdgeInsets.only(bottom: 10),

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),

      clipBehavior: Clip.antiAlias,

      child: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [AppColors.tile, Color(0xFF292340)],
          ),
        ),

        child: ListTile(
          onTap: () => context.goto(NowPlayPage(songTitle: songTitle)),

          leading: CircleAvatar(
            backgroundColor: AppColors.accent.withValues(alpha: 0.18),
            child: Icon(Icons.music_note, color: AppColors.accent),
          ),

          title: CustomText(
            songTitle,
            AppColors.title,
            fontFamily: GoogleFonts.poppins,
            fontSize: AppFontSizes.medium,
            fontWeight: FontWeight.w600,
          ),

          subtitle: CustomText(
            'Track $songNumber',
            AppColors.subtitle,
            fontFamily: GoogleFonts.inter,
            fontSize: AppFontSizes.small,
            fontWeight: FontWeight.w400,
          ),

          trailing: const Icon(Icons.play_arrow, color: AppColors.accent),
        ),
      ),
    );
  }
}
