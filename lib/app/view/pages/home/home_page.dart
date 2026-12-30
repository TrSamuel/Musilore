import 'package:material_ui/material_ui.dart';

import 'widgets/home_app_bar.dart';
import 'widgets/song_list_item.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const HomeAppBar(),

      body: SafeArea(
        child: ListView.builder(
          padding: const EdgeInsets.all(16),

          itemCount: 34,
          itemBuilder: (context, index) => SongListItem(index: index),
        ),
      ),
    );
  }
}
