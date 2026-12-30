import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../common/widgets/custom_text.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/typography/app_font_sizes.dart';

class NowPlayPage extends StatelessWidget {
  const NowPlayPage({super.key, required this.songTitle});

  final String songTitle;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: CustomText(
          songTitle,
          AppColors.title,
          fontFamily: GoogleFonts.montserrat,
          fontSize: AppFontSizes.large,
          fontWeight: FontWeight.w700,
        ),
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 260,
                height: 260,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(28),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [AppColors.accent, AppColors.tile],
                  ),
                ),
                child: const Icon(Icons.music_note_rounded, size: 112, color: AppColors.title),
              ),

              const SizedBox(height: 36),

              CustomText(
                songTitle,
                AppColors.title,
                fontFamily: GoogleFonts.poppins,
                fontSize: AppFontSizes.large,
                fontWeight: FontWeight.w600,
              ),

              const SizedBox(height: 8),

              const CustomText('Unknown Artist', AppColors.subtitle),

              const SizedBox(height: 32),

              Slider(value: 0.35, onChanged: (_) {}),

              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomText('1:12', AppColors.subtitle),
                  CustomText('3:28', AppColors.subtitle),
                ],
              ),

              const SizedBox(height: 24),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.shuffle_rounded),
                    color: AppColors.subtitle,
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.skip_previous_rounded),
                    iconSize: 38,
                    color: AppColors.title,
                  ),
                  IconButton.filled(
                    onPressed: () {},
                    icon: Icon(Icons.play_arrow_rounded),
                    iconSize: 38,
                    style: ButtonStyle(backgroundColor: WidgetStatePropertyAll(AppColors.accent)),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.skip_next_rounded),
                    iconSize: 38,
                    color: AppColors.title,
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.repeat_rounded),
                    color: AppColors.subtitle,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
