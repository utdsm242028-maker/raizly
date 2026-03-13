import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AlphabetScreen extends StatelessWidget {
  const AlphabetScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFF9800),
              Color(0xFFE8F5E9),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 20),

              /// 🔹 TARJETA PRINCIPAL
              Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF2F2F2),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'Aprendamos el Alfabeto',
                        style: GoogleFonts.roboto(
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      const SizedBox(height: 20),

                      /// 🔸 FILAS DE LETRAS
                      _lettersGrid(),

                      const SizedBox(height: 20),

                      Text(
                        'Más ejemplos',
                        style: GoogleFonts.roboto(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      const SizedBox(height: 15),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: const [
                          ExampleCard(
                            emoji: "🌽",
                            letter: "aa",
                            word: "Milpa",
                          ),
                          ExampleCard(
                            emoji: "🐶",
                            letter: "ee",
                            word: "Perro",
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),

      /// 🔹 BARRA INFERIOR
      bottomNavigationBar: SafeArea(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          padding: const EdgeInsets.symmetric(vertical: 18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(36),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 12,
                offset: Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: const [
              Icon(Icons.home, size: 28, color: Colors.grey),
              Icon(Icons.book_rounded, size: 28, color: Colors.orange),
              Icon(Icons.emoji_events, size: 28, color: Colors.grey),
              Icon(Icons.person, size: 28, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }

  Widget _lettersGrid() {
    return Column(
      children: const [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            LetterCard(emoji: "🐵", letter: "a", word: "Niño"),
            LetterCard(emoji: "👗", letter: "e", word: "Ropa"),
          ],
        ),
        SizedBox(height: 15),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            LetterCard(emoji: "🐐", letter: "i", word: "Chivo"),
            LetterCard(emoji: "🦩", letter: "o", word: "Garza"),
          ],
        ),
        SizedBox(height: 15),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            LetterCard(emoji: "🧺", letter: "u", word: "Tenate"),
          ],
        ),
      ],
    );
  }
}

/// 🔸 TARJETA DE LETRA
class LetterCard extends StatelessWidget {
  final String emoji;
  final String letter;
  final String word;

  const LetterCard({
    Key? key,
    required this.emoji,
    required this.letter,
    required this.word,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.orange, width: 2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Text(
            emoji,
            style: const TextStyle(fontSize: 32),
          ),
          const SizedBox(height: 5),
          Text(
            letter,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            word,
            style: const TextStyle(fontSize: 14),
          ),
        ],
      ),
    );
  }
}

/// 🔸 TARJETA DE EJEMPLOS
class ExampleCard extends StatelessWidget {
  final String emoji;
  final String letter;
  final String word;

  const ExampleCard({
    Key? key,
    required this.emoji,
    required this.letter,
    required this.word,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.orange, width: 2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Text(
            emoji,
            style: const TextStyle(fontSize: 30),
          ),
          const SizedBox(height: 5),
          Text(
            letter,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            word,
            style: const TextStyle(fontSize: 14),
          ),
        ],
      ),
    );
  }
}