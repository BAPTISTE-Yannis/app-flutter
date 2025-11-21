import 'package:flutter/material.dart';
import 'package:app_01/models/album.dart';

class AlbumDescription extends StatelessWidget {
  final Album album;

  const AlbumDescription({super.key, required this.album});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Image.asset(
            album.cover,
            width: 200,
            height: 200,
            fit: BoxFit.cover,
          ),
        ),

        const SizedBox(height: 12),

        Text(
          album.title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 4),

        Text(
          album.artist.name,
          style: const TextStyle(
            fontSize: 16,
            color: Colors.grey,
          ),
        ),

        const SizedBox(height: 12),

        const Text(
          "Titres",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 6),
        ...album.musicTitles.map(
              (music) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 2),
            child: Text(
              "- ${music.title}",
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ),
      ],
    );
  }
}
