import 'package:flutter/material.dart';
import 'package:app_01/models/album.dart';
import 'package:app_01/models/artist.dart';
import 'package:app_01/models/music_title.dart';
import 'package:app_01/widgets/molecules/AlbumDescription.dart';
import 'package:app_01/widgets/atoms/CustomButton.dart';
import 'package:app_01/pages/SettingPage.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final artist = Artist(
      id: "a1",
      name: "John Doe",
      style: "Pop",
    );

    final album = Album(
      id: "alb1",
      title: "Best Of John",
      artist: artist,
      musicTitles: [
        MusicTitle(
          title: "Morning Sun",
          artist: artist,
          releaseDate: DateTime(2023, 10, 1),
        ),
        MusicTitle(
          title: "Night Drive",
          artist: artist,
          releaseDate: DateTime(2023, 10, 2),
        ),
      ],
      cover: "assets/images/cover.jpg",
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Album du jour",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            AlbumDescription(album: album),

            const SizedBox(height: 40),

            CustomButton(
              text: "Aller aux paramètres",
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SettingsPage()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
