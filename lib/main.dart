import 'dart:math';
import 'package:flutter/material.dart';
import 'package:assets_audio_player/assets_audio_player.dart';

void main() {
  runApp(const XylophoneApp());
}

class XylophoneApp extends StatefulWidget {
  const XylophoneApp({super.key});

  @override
  State<XylophoneApp> createState() => _XylophoneAppState();
}

class _XylophoneAppState extends State<XylophoneApp> {
  static final AssetsAudioPlayer player = AssetsAudioPlayer();

  final List<String> letters = ['A', 'B', 'C', 'D', 'E', 'F', 'G'];
  String randomLetter = 'A';

  void onLetterTap(String letter) {
    // Play the tapped letter sound
    player.open(
      Audio("assets/audio/$letter.wav"),
      autoStart: true,
      showNotification: false,
    );

    // Update the letter shown on screen
    setState(() {
      randomLetter = letter;
    });
  }



  void generateRandomLetter() {
    setState(() {
      randomLetter = letters[Random().nextInt(letters.length)];
    });
  }

  GestureDetector buildNoteContainer({
    required String letter,
    required Color color,
    required double width,
  }) {
    return GestureDetector(
      onTap: () => onLetterTap(letter),
      child: Container(
        height: 70,
        width: width,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: Text(
            letter,
            style: const TextStyle(
              fontSize: 20,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.green[900],
        appBar: AppBar(
          title: const Text('Xylophone'),
          centerTitle: true,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                randomLetter,
                style: const TextStyle(
                  fontSize: 70,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
                const SizedBox(height: 40,),

                buildNoteContainer(width:300, color:Colors.pink[300]!,letter:'A'),
                const SizedBox(height: 20),
                buildNoteContainer(width:260, color:Colors.brown, letter: 'B'),

                const SizedBox(height: 20),

                buildNoteContainer(width:240, color:Colors.yellow, letter: 'C'),

                const SizedBox(height: 20),

                buildNoteContainer(width:220, color:Colors.orange, letter: 'D'),

                const SizedBox(height: 20),

                buildNoteContainer(width:200, color: Colors.red, letter:'E'),

                const SizedBox(height: 20),

                buildNoteContainer(width:180, color:Colors.blue, letter:'F'),

                const SizedBox(height: 20),

                buildNoteContainer(width:160, color:Colors.grey, letter:'G'),

              ],
            ),
          ),
        ),
    );
  }
}
