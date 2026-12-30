import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../common/widgets/custom_text.dart';
import '../../../core/extensions/navigatorx.dart';
import '../../../core/theme/app_colors.dart';

class PlaylistsPage extends StatelessWidget {
  const PlaylistsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: CustomText(
          'Playlists',
          AppColors.title,

          fontFamily: GoogleFonts.montserrat,
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),

          onPressed: context.back,
        ),
      ),

      body: const Center(
        child: CustomText(
          'Playlists',
          AppColors.title,

          fontFamily: GoogleFonts.poppins,
        ),
      ),
    );
  }
}
