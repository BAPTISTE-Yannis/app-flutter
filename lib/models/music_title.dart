import 'package:app_01/models/artist.dart';

class MusicTitle {
  final String title;
  final Artist artist;
  final DateTime releaseDate;

  MusicTitle(
      {required this.title,
        required this.artist,
        required this.releaseDate});
}