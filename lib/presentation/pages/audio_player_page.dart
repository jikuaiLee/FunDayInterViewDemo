import 'package:flutter/material.dart';
import 'package:funday_interview_demo/domain/entities/audio_entity.dart';

class AudioPlayerPage extends StatelessWidget {
  final AudioEntity audio;
  const AudioPlayerPage({required this.audio});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(audio.title)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(audio.title),
            IconButton(
              icon: Icon(Icons.play_arrow),
              iconSize: 64.0,
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}