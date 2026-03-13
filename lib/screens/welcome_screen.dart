import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color.fromRGBO(255, 152, 0, 1), // naranja arriba
              Colors.white,                   // blanco abajo
            ],
            stops: [
              0.0,  // inicio naranja
              0.5,  // 👈 el blanco empieza más arriba (70% de la pantalla)
            ],
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.only(top: 100),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // IMAGEN
                Image.asset(
                  'lib/assets/images/raizly_mono.png',
                  height: 300,
                ),

                const SizedBox(height: 24),

                // TÍTULO
                Text(
                'Raízly',
                textAlign: TextAlign.center,
                style: GoogleFonts.roboto(
                  fontSize: 64,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
              ),
                const SizedBox(height: 12),

                // SUBTÍTULO
                Text(
                  'Aprende las 24 horas y descubre\nculturas maravillosas',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.roboto(
                    fontSize: 20,
                    fontWeight: FontWeight.w300,
                    color: const Color.fromARGB(255, 0, 0, 0),
                  ),
                ),

                const SizedBox(height: 40),

                // TEXTO EXTRA
                Text(
                  'La app de idiomas más divertidas',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.roboto(
                    fontSize: 20,
                    fontWeight: FontWeight.w300,
                    color: const Color.fromARGB(255, 0, 0, 0),
                  ),
                ),

                const SizedBox(height: 30),

                // BOTÓN
                Container(
  decoration: const BoxDecoration(
    shape: BoxShape.circle,
    boxShadow: [
      BoxShadow(
        color: Colors.black26,
        blurRadius: 10,
        offset: Offset(0, 4),
      ),
    ],
  ),
  child: CircleAvatar(
    radius: 28,
    backgroundColor: const Color.fromARGB(255, 46, 204, 112),
    child: IconButton(
      icon: const Icon(
        Icons.arrow_forward_rounded,
        color: Colors.white,
        size: 28,
      ),
      onPressed: () {
        Navigator.pushNamed(context, '/login');
      },
    ),
  ),
)
              ],
            ),
          ),
        ),
      ),
    );
  }
}