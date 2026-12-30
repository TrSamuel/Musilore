import 'package:material_ui/material_ui.dart';

import 'animated_equalizer_icon.dart';
import 'custom_text.dart';
import '../../core/theme/app_colors.dart';
import '../../core/typography/app_font_sizes.dart';

class MiniPlayer extends StatefulWidget {
  const MiniPlayer({
    super.key,
    required this.songTitle,
    required this.onTap,
    required this.onClose,
  });

  final String songTitle;
  final VoidCallback onTap;
  final VoidCallback onClose;

  @override
  State<MiniPlayer> createState() => _MiniPlayerState();
}

class _MiniPlayerState extends State<MiniPlayer> {
  bool _isPlaying = true;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Material(
        color: AppColors.accentDark,
        child: ListTile(
          onTap: widget.onTap,

          leading: Hero(
            tag: 'player-artwork',
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                gradient: const LinearGradient(
                  colors: [AppColors.accent, AppColors.tileGradientEnd],
                ),
              ),
              child: const Icon(Icons.music_note, color: AppColors.title),
            ),
          ),

          title: CustomText(widget.songTitle, AppColors.title, fontSize: AppFontSizes.medium),

          subtitle: const CustomText('Now playing', AppColors.subtitle),

          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (_isPlaying) ...[
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  child: AnimatedEqualizerIcon(),
                ),
              ],

              IconButton(
                onPressed: () => setState(() => _isPlaying = !_isPlaying),
                icon: _isPlaying
                    ? const Icon(Icons.pause, color: AppColors.title)
                    : const Icon(Icons.play_arrow, color: AppColors.title),
              ),
              IconButton(
                onPressed: widget.onClose,
                icon: const Icon(Icons.close, color: AppColors.subtitle),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
