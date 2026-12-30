import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../common/widgets/animated_equalizer_icon.dart';
import '../../../common/widgets/custom_text.dart';
import '../../../core/extensions/navigatorx.dart';
import '../../../core/spacing/app_gaps.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/typography/app_font_sizes.dart';
import 'widgets/now_playing_slider.dart';

class NowPlayPage extends StatefulWidget {
  const NowPlayPage({super.key, required this.songTitle});

  final String songTitle;

  @override
  State<NowPlayPage> createState() => _NowPlayPageState();
}

class _NowPlayPageState extends State<NowPlayPage> {
  bool _isFavorite = false;
  bool _isPlaying = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: CustomText(
          widget.songTitle,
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

        actions: [
          IconButton(
            onPressed: () => setState(() => _isFavorite = !_isFavorite),
            icon: Icon(
              _isFavorite ? Icons.favorite : Icons.favorite_border,
              color: _isFavorite ? AppColors.favorite : AppColors.white,
            ),
          ),
        ],
      ),

      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final artworkSize = (constraints.maxWidth - 48).clamp(0.0, 260.0);

            return SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: (constraints.maxHeight - 48).clamp(0.0, double.infinity),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Hero(
                      tag: 'player-artwork',
                      flightShuttleBuilder:
                          (
                            flightContext,
                            animation,
                            flightDirection,
                            fromHeroContext,
                            toHeroContext,
                          ) {
                            return AnimatedBuilder(
                              animation: animation,
                              builder: (context, child) {
                                return Transform.scale(
                                  scale:
                                      0.9 + 0.1 * Curves.easeInOutCubic.transform(animation.value),
                                  child: child,
                                );
                              },
                              child: Material(
                                color: AppColors.transparent,
                                child: toHeroContext.widget,
                              ),
                            );
                          },
                      child: Container(
                        width: artworkSize,
                        height: artworkSize,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(28),
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [AppColors.accent, AppColors.tile],
                          ),
                        ),
                        child: Icon(
                          Icons.music_note_rounded,
                          size: artworkSize * 0.43,
                          color: AppColors.title,
                        ),
                      ),
                    ),

                    AppGaps.extraLarge,

                    CustomText(
                      widget.songTitle,
                      AppColors.title,
                      fontFamily: GoogleFonts.poppins,
                      fontSize: AppFontSizes.large,
                      fontWeight: FontWeight.w600,
                    ),

                    AppGaps.small,

                    const CustomText('Unknown Artist', AppColors.subtitle),

                    if (_isPlaying) ...[AppGaps.small, const AnimatedEqualizerIcon()],

                    AppGaps.large,

                    const NowPlayingSlider(),

                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText('1:12', AppColors.subtitle),
                        CustomText('3:28', AppColors.subtitle),
                      ],
                    ),

                    AppGaps.medium,

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(Icons.shuffle_rounded),
                          color: AppColors.subtitle,
                        ),

                        IconButton(
                          onPressed: () {},
                          icon: const Icon(Icons.skip_previous_rounded),
                          iconSize: 38,
                          color: AppColors.title,
                        ),

                        IconButton.filled(
                          onPressed: () => setState(() => _isPlaying = !_isPlaying),
                          icon: Icon(_isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded),
                          iconSize: 38,
                          style: ButtonStyle(
                            backgroundColor: WidgetStatePropertyAll(AppColors.accent),
                          ),
                        ),

                        IconButton(
                          onPressed: () {},
                          icon: const Icon(Icons.skip_next_rounded),
                          iconSize: 38,
                          color: AppColors.title,
                        ),

                        IconButton(
                          onPressed: () {},
                          icon: const Icon(Icons.repeat_rounded),
                          color: AppColors.subtitle,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
