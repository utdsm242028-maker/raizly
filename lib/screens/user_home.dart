import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'lesson_practice_screen.dart';
import 'settings_screen.dart';

class UserHomeScreen extends StatefulWidget {
  const UserHomeScreen({Key? key}) : super(key: key);

  @override
  State<UserHomeScreen> createState() => _UserHomeScreenState();
}

class _UserHomeScreenState extends State<UserHomeScreen> {
  int? selectedLevel;
  int selectedBottomIndex = 0;

  static const double circleSize = 120;
  static const double spacing = 16;

  // 🔹 NOMBRES DE LAS UNIDADES
  final List<String> lessonNames = [
    "Saludos",
    "Presentarse",
    "Familia",
    "Números",
    "Comida",
    "Animales"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFF9800), Color(0xFFE8F5E9)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 30),
              _header(),
              const SizedBox(height: 20),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.only(bottom: 120),
                  child: Column(
                    children: [
                      const SizedBox(height: 30),
                      if (selectedLevel != null) ...[
                        Container(
                          margin: const EdgeInsets.symmetric(horizontal: 16),
                          padding: const EdgeInsets.all(18),
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(255, 255, 255, 255),
                            borderRadius: BorderRadius.circular(40),
                          ),
                          child: _selectedLevelCard(),
                        ),
                        const SizedBox(height: 20),
                      ],
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 16),
                        padding: const EdgeInsets.fromLTRB(16, 20, 16, 20),
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 255, 255, 255),
                          borderRadius: BorderRadius.circular(35),
                        ),
                        child: Column(
                          children: [
                            if (selectedLevel == null) ...[
                              _levelsRow(1),
                              const SizedBox(height: spacing),
                            ],
                            _levelsRow(4),
                            const SizedBox(height: spacing),
                            _levelsRow(7),
                          ],
                        ),
                      ),
                      const SizedBox(height: 70),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Text(
                          'Etapa 2',
                          style: GoogleFonts.roboto(
                              fontWeight: FontWeight.w500, fontSize: 20),
                        ),
                      ),
                      const SizedBox(height: 15),
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 24),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: const Color(0xFF34C759),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Center(
                          child: Text(
                            '🔒 5 niveles para desbloquear',
                            style: GoogleFonts.roboto(
                              color: Colors.white,
                              fontSize: 25,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      IgnorePointer(
                        child: ClipRect(
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
                            child: Opacity(
                              opacity: 0.4,
                              child: Container(
                                margin: const EdgeInsets.symmetric(horizontal: 32),
                                child: Column(
                                  children: [
                                    _disabledLevelsRow(),
                                    const SizedBox(height: spacing),
                                    _disabledLevelsRow(),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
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
            children: [
              _bottomIcon(Icons.home, 0),
              _bottomIcon(Icons.book_rounded, 3),
              _bottomIcon(Icons.emoji_events, 2),
              _bottomIcon(Icons.person, 4),
            ],
          ),
        ),
      ),
    );
  }

  Widget _header() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          _pill('Zapoteco'),
          const Spacer(),
          _emojiPill('🔥', '1'),
          const SizedBox(width: 20),
          _emojiPill('🪶', '10'),
          const SizedBox(width: 20),
          MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => SettingsScreen(nombre: "Usuario"),
                  ),
                );
              },
              child: const Icon(
                Icons.settings_outlined,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _pill(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _emojiPill(String emoji, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 16)),
          const SizedBox(width: 4),
          Text(
            text,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _bottomIcon(IconData icon, int index) {
    final color =
        selectedBottomIndex == index ? Colors.orange : Colors.grey;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        if (index == 4) {
          Navigator.of(context).pushNamed('/settings');
          return;
        }

        setState(() {
          selectedBottomIndex = index;
        });
      },
      child: SizedBox(
        width: 60,
        child: Icon(icon, size: 28, color: color),
      ),
    );
  }

  Widget _levelsRow(int start) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(3, (i) {
        final level = start + i;
        if (level > 6) return _lockedCircle();

        return GestureDetector(
          onTap: () {
            setState(() {
              selectedLevel =
                  selectedLevel == level ? null : level;
            });
          },
          child: _levelCircle(level),
        );
      }),
    );
  }

  Widget _disabledLevelsRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(3, (_) => _lockedCircle()),
    );
  }

  Widget _levelCircle(int number) {
    return Container(
      width: circleSize,
      height: circleSize,
      decoration: const BoxDecoration(
        color: Colors.orange,
        shape: BoxShape.circle,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '$number',
            style: GoogleFonts.roboto(
              fontSize: 48,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          Text(
            'Nivel',
            style: GoogleFonts.roboto(
              fontSize: 20,
              fontWeight: FontWeight.w400,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _lockedCircle() {
    return Container(
      width: circleSize,
      height: circleSize,
      decoration: const BoxDecoration(
        color: Color.fromARGB(255, 187, 187, 187),
        shape: BoxShape.circle,
      ),
      child: const Icon(
        Icons.lock,
        color: Color.fromARGB(255, 117, 117, 117),
        size: 49,
      ),
    );
  }

  Widget _selectedLevelCard() {
    return Stack(
      children: [
        Row(
          children: [
            _levelCircle(selectedLevel!),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'Unidad $selectedLevel',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    lessonNames[selectedLevel! - 1],
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 12),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              LessonPracticeScreen(level: selectedLevel!),
                        ),
                      );
                    },
                    child: Container(
                      height: 40,
                      width: 125,
                      decoration: BoxDecoration(
                        color: Colors.orange,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: const Center(
                        child: Text(
                          'Practicar',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        Positioned(
          top: 0,
          right: 0,
          child: GestureDetector(
            onTap: () {
              setState(() {
                selectedLevel = null;
              });
            },
            child: const Padding(
              padding: EdgeInsets.all(8.0),
              child: Icon(
                Icons.close,
                color: Color.fromARGB(255, 187, 187, 187),
                size: 24,
              ),
            ),
          ),
        ),
      ],
    );
  }
}