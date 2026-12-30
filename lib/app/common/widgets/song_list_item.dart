import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import 'custom_text.dart';
import 'animated_equalizer_icon.dart';
import '../notifiers/current_song_notifier.dart';
import '../../core/theme/app_colors.dart';
import '../../core/typography/app_font_sizes.dart';

class SongListItem extends StatefulWidget {
  const SongListItem({super.key, required this.index, required this.onTap});

  final int index;
  final ValueChanged<String> onTap;

  @override
  State<SongListItem> createState() => _SongListItemState();
}

class _SongListItemState extends State<SongListItem> {
  bool _isFavorite = false;

  @override
  Widget build(BuildContext context) {
    final songNumber = widget.index + 1;
    final songTitle = 'Song $songNumber.mp3';

    return Card(
      color: AppColors.transparent,

      margin: const EdgeInsets.only(bottom: 10),

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),

      clipBehavior: Clip.antiAlias,

      child: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [AppColors.tile, AppColors.tileGradientEnd],
          ),
        ),

        child: ListTile(
          onTap: () => widget.onTap(songTitle),

          leading: CircleAvatar(
            backgroundColor: AppColors.accent.withValues(alpha: 0.18),
            child: ValueListenableBuilder<String?>(
              valueListenable: currentSongTitle,
              builder: (context, currentTitle, child) {
                final isPlaying = currentTitle == songTitle;

                return isPlaying
                    ? const AnimatedEqualizerIcon()
                    : const Icon(Icons.music_note, color: AppColors.accent);
              },
            ),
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

          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                onPressed: () => setState(() => _isFavorite = !_isFavorite),
                icon: Icon(
                  _isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: _isFavorite ? AppColors.favorite : AppColors.subtitle,
                ),
              ),

              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.playlist_add_rounded, color: AppColors.subtitle),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
