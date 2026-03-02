import 'package:flutter/material.dart';
import 'package:funday_interview_demo/domain/entities/audio_entity.dart';
import 'audio_player_page.dart';

class HomePage extends StatelessWidget {
final List<AudioEntity> audios = [
    AudioEntity(id: "1", title: "test1", url: "h1.mp3", modified: "2023"),
    AudioEntity(id: "2", title: "test2", url: "htt.mp3", modified: "2024"),
    AudioEntity(id: "3", title: "test3", url: "ht", modified: "2023"),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('FunDay')),
      body: ListView.builder(
        itemCount: audios.length,
        itemBuilder: (context, index) {
          final audio = audios[index];

          return ListTile(
            title: Text(audio.title),
            trailing: IconButton(
              icon: Icon(Icons.play_arrow),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AudioPlayerPage(audio: audios.first),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}