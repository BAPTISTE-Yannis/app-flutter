import 'package:app_01/models/album.dart';
import 'package:app_01/models/artist.dart';
import 'package:app_01/models/music_title.dart';

class AppConstants {

  final Artist defaultArtist = Artist(
    id: "artist_001",
    name: "John Doe",
    style: "Pop",
  );

  final List<MusicTitle> defaultTitles = [
    MusicTitle(
      title: "First Track",
      artist: Artist(
        id: "artist_001",
        name: "John Doe",
        style: "Pop",
      ),
      releaseDate: DateTime(2024, 01, 01),
    ),
    MusicTitle(
      title: "Second Track",
      artist: Artist(
        id: "artist_001",
        name: "John Doe",
        style: "Pop",
      ),
      releaseDate: DateTime(2024, 02, 01),
    ),
  ];

  final Album firstAlbum = Album(
    id: "album_001",
    title: "My First Album",
    artist: Artist(
      id: "artist_001",
      name: "John Doe",
      style: "Pop",
    ),
    musicTitles: [
      MusicTitle(
        title: "First Track",
        artist: Artist(
          id: "artist_001",
          name: "John Doe",
          style: "Pop",
        ),
        releaseDate: DateTime(2024, 01, 01),
      ),
      MusicTitle(
        title: "Second Track",
        artist: Artist(
          id: "artist_001",
          name: "John Doe",
          style: "Pop",
        ),
        releaseDate: DateTime(2024, 02, 01),
      ),
    ],
    cover: "assets/images/cover.jpg",
  );
}
