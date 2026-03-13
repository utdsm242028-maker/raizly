import 'package:flutter/material.dart';
import 'package:raizly/screens/lesson_practice_screen_2.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:permission_handler/permission_handler.dart';
import 'dart:math' as math;

class LessonPracticeScreen extends StatefulWidget {
  final int level;

  const LessonPracticeScreen({Key? key, required this.level}) : super(key: key);

  @override
  State<LessonPracticeScreen> createState() => _LessonPracticeScreenState();
}

class _LessonPracticeScreenState extends State<LessonPracticeScreen> {
  final AudioPlayer player = AudioPlayer();
  
  bool mostrarSignificado = false;
  String palabra = "Sicarú siado´";
  String significado = "Buenos dias";

  stt.SpeechToText speech = stt.SpeechToText();
  bool escuchando = false;
  String textoDetectado = "";
  bool pronunciacionCorrecta = false;

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  // Lógica de audio que YA te funciona
  Future<void> reproducirAudio() async {
    try {
      await player.play(AssetSource('assets/audios/sicaru.mp3'));
    } catch (e) {
      print("Error al reproducir: $e");
    }
  }

  void escuchar() async {
    var status = await Permission.microphone.request();
    if (status != PermissionStatus.granted) return;

    bool disponible = await speech.initialize(
      onStatus: (val) {
        if (val == "notListening" || val == "done") {
          setState(() => escuchando = false);
        }
      },
      onError: (val) => setState(() => escuchando = false),
    );

    if (disponible) {
      setState(() {
        escuchando = true;
        pronunciacionCorrecta = false;
        textoDetectado = "";
      });

      speech.listen(
        localeId: "es_MX",
        onResult: (result) {
          setState(() {
            textoDetectado = result.recognizedWords.toLowerCase();
            verificarPronunciacion(textoDetectado);
          });
        },
      );
    }
  }

  void verificarPronunciacion(String texto) {
    List<String> variantes = ["sicaru", "sikaru", "siado", "sicarú", "buenos"];
    for (var v in variantes) {
      if (texto.contains(v)) {
        setState(() {
          pronunciacionCorrecta = true;
          escuchando = false;
        });
        speech.stop();
        break;
      }
    }
  }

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
              // HEADER CON DISEÑO DE PASTILLAS (Pills)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: Row(
                  children: [
                    _pill('Zapoteco'),
                    const Spacer(),
                    _emojiPill('🔥', '1'),
                    const SizedBox(width: 20), 
                    _emojiPill('🪶', '10'),
                    const SizedBox(width: 15),
                    const Icon(Icons.settings, color: Colors.white),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Column(
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ),
                      Text('Unidad ${widget.level}',
                          style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16, color: Colors.grey)),
                      const Text('Saludos',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                      const SizedBox(height: 16),
                      const Divider(),
                      const SizedBox(height: 16),
                      const Text('Escucha y pronuncia',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 18),

                      // TARJETA DE PALABRA VERDE
                      GestureDetector(
                        onTap: () => setState(() => mostrarSignificado = !mostrarSignificado),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 15),
                          decoration: BoxDecoration(
                            color: const Color(0xFF34C759),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Column(
                            children: [
                              Text(palabra,
                                  style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                              if (mostrarSignificado)
                                Padding(
                                  padding: const EdgeInsets.only(top: 4),
                                  child: Text(significado, style: const TextStyle(color: Colors.white, fontSize: 16)),
                                ),
                              const SizedBox(height: 8),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: List.generate(7, (_) => _smallBar()),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const Spacer(),

                      // BOTÓN REPRODUCIR (Diseño original naranja)
                      GestureDetector(
                        onTap: reproducirAudio,
                        child: Container(
                          width: 90, height: 90,
                          decoration: const BoxDecoration(color: Colors.orange, shape: BoxShape.circle),
                          child: const Icon(Icons.play_arrow_rounded, size: 80, color: Colors.white),
                        ),
                      ),

                      const Spacer(),

                      // SECCIÓN DE MICRÓFONO Y ONDAS ANIMADAS
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          GestureDetector(
                            onTap: escuchar,
                            child: Container(
                              width: 50, height: 50,
                              decoration: BoxDecoration(
                                color: escuchando ? Colors.red : Colors.grey.shade200,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(escuchando ? Icons.stop : Icons.mic, 
                                  color: escuchando ? Colors.white : Colors.black),
                            ),
                          ),
                          const SizedBox(width: 15),
                          // Ondas que reaccionan al estado "escuchando"
                          SizedBox(
                            width: 100,
                            height: 30,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: List.generate(6, (i) => _WaveBar(escuchando)),
                            ),
                          ),
                          const SizedBox(width: 15),
                          // Icono de check animado
                          AnimatedOpacity(
                            duration: const Duration(milliseconds: 300),
                            opacity: pronunciacionCorrecta ? 1.0 : 0.2,
                            child: const Icon(Icons.check_circle, color: Colors.green, size: 35),
                          ),
                        ],
                      ),

                      const Spacer(),

                      // BOTÓN CONTINUAR
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: pronunciacionCorrecta ? () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => const LessonPracticeStep2()));
                          } : null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                            disabledBackgroundColor: Colors.grey.shade300,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                          child: const Text('Continuar', 
                              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                        ),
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
    );
  }

  // --- WIDGETS DE SOPORTE PARA EL DISEÑO ---

  Widget _emojiPill(String emoji, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 14)),
          const SizedBox(width: 4),
          Text(text, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
        ],
      ),
    );
  }

  Widget _pill(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
    );
  }

  Widget _smallBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 2),
      width: 10, height: 3,
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.5), borderRadius: BorderRadius.circular(2)),
    );
  }
}

// Clase para las barras de sonido animadas
class _WaveBar extends StatelessWidget {
  final bool animar;
  const _WaveBar(this.animar);

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 4,
      // Si está escuchando, genera una altura aleatoria, si no, se queda pequeña
      height: animar ? (5.0 + math.Random().nextInt(20).toDouble()) : 10,
      decoration: BoxDecoration(
        color: const Color(0xFF34C759),
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }
}