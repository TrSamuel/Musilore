import 'package:material_ui/material_ui.dart';

import 'widgets/playlists_page/playlists_app_bar.dart';
import 'widgets/playlists_page/playlist_list_item.dart';

class PlaylistsPage extends StatelessWidget {
  const PlaylistsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PlaylistsAppBar(),

      body: SafeArea(
        child: ListView.builder(
          padding: const EdgeInsets.all(16),

          itemCount: 10,
          itemBuilder: (context, index) => PlaylistListItem(index: index),
        ),
      ),
    );
  }
}
