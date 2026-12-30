part of '../home_page.dart';

extension HomePageLogic on HomePage {
  void _openSong(BuildContext context, String songTitle) {
    currentSongTitle.value = songTitle;
    context.goto(NowPlayPage(songTitle: songTitle));
  }
}
