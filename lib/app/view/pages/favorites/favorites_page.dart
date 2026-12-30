import 'package:material_ui/material_ui.dart';

import '../../../common/notifiers/current_song_notifier.dart';
import '../../../common/widgets/mini_player.dart';
import '../../../common/widgets/song_list_item.dart';
import '../../../core/extensions/navigatorx.dart';
import '../nowplay/nowplay_page.dart';
import 'widgets/favorites_app_bar.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const FavoritesAppBar(),

      body: SafeArea(
        child: ListView.builder(
          padding: const EdgeInsets.all(16),

          itemCount: 34,
          itemBuilder: (context, index) => SongListItem(
            index: index,
            onTap: (songTitle) {
              currentSongTitle.value = songTitle;
              context.goto(NowPlayPage(songTitle: songTitle));
            },
          ),
        ),
      ),

      bottomNavigationBar: ValueListenableBuilder<String?>(
        valueListenable: currentSongTitle,
        builder: (context, songTitle, child) {
          if (songTitle == null) {
            return const SizedBox.shrink();
          }

          return MiniPlayer(
            songTitle: songTitle,
            onTap: () => context.goto(NowPlayPage(songTitle: songTitle)),
            onClose: () => currentSongTitle.value = null,
          );
        },
      ),
    );
  }
}
