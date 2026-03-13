import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TermsScreen extends StatelessWidget {
  const TermsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        title: Text(
          'Términos y Condiciones',
          style: GoogleFonts.roboto(
            color: Colors.black,
            fontWeight: FontWeight.w600,
            fontSize: 20
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: ScrollConfiguration(
        behavior: const ScrollBehavior().copyWith(overscroll: false),
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 28,
            vertical: 30,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    /// 🔹 ICONO SIMPLE (sin diseño)
                    const Icon(
                      Icons.info,
                      color: Color(0xFF9CA3AF),
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Informacion importante',
                            style: GoogleFonts.roboto(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Última actualización: 5 de febrero del 2026',
                            style: GoogleFonts.roboto(
                              fontSize: 13,
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 65),

              Text(
                'Al utilizar la aplicación móvil Raizly, el usuario acepta los presentes Términos y Condiciones. Si no está de acuerdo con ellos, deberá abstenerse de utilizar la aplicación.',
                style: GoogleFonts.roboto(
                  fontSize: 14,
                  height: 1.7,
                ),
                textAlign: TextAlign.justify,
              ),

              const SizedBox(height: 18),

              Text(
                'Raizly es una aplicación educativa cuyo objetivo es apoyar el aprendizaje de lenguas indígenas del estado de Oaxaca mediante contenidos digitales, prácticas y evaluaciones interactivas.',
                style: GoogleFonts.roboto(
                  fontSize: 14,
                  height: 1.7,
                ),
                textAlign: TextAlign.justify,
              ),

              const SizedBox(height: 18),

              Text(
                'El usuario se compromete a utilizar la aplicación únicamente con fines educativos y personales, así como a no realizar acciones que afecten el correcto funcionamiento de la aplicación o el acceso de otros usuarios.',
                style: GoogleFonts.roboto(
                  fontSize: 14,
                  height: 1.7,
                ),
                textAlign: TextAlign.justify,
              ),

              const SizedBox(height: 18),

              Text(
                'Para acceder a ciertas funciones, el usuario podrá registrarse proporcionando información básica. El usuario es responsable del uso de su cuenta y de la veracidad de los datos proporcionados.',
                style: GoogleFonts.roboto(
                  fontSize: 14,
                  height: 1.7,
                ),
                textAlign: TextAlign.justify,
              ),

              const SizedBox(height: 18),

              Text(
                'Los contenidos, imágenes, audios y textos incluidos en la aplicación son de uso educativo y cultural. Queda prohibida su reproducción o uso con fines comerciales sin autorización.',
                style: GoogleFonts.roboto(
                  fontSize: 14,
                  height: 1.7,
                ),
                textAlign: TextAlign.justify,
              ),

              const SizedBox(height: 18),

              Text(
                'Raizly no se hace responsable por fallas técnicas temporales, interrupciones del servicio o pérdidas de información causadas por factores externos.',
                style: GoogleFonts.roboto(
                  fontSize: 14,
                  height: 1.7,
                ),
                textAlign: TextAlign.justify,
              ),

              const SizedBox(height: 18),

              Text(
                'Raizly se reserva el derecho de modificar estos Términos y Condiciones en cualquier momento. Las modificaciones serán notificadas dentro de la aplicación.',
                style: GoogleFonts.roboto(
                  fontSize: 14,
                  height: 1.7,
                ),
                textAlign: TextAlign.justify,
              ),

              const SizedBox(height: 35),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        /// 🔹 ICONO SIMPLE (sin diseño)
                        const Icon(
                          Icons.info,
                          color: Color(0xFF9CA3AF),
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              Text(
                                '¿Tienes preguntas?',
                                style: GoogleFonts.roboto(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 10),

                              Text(
                                'Contáctanos si necesitas aclarar algún punto de estos términos.',
                                style: GoogleFonts.roboto(
                                  fontSize: 14,
                                  height: 1.6,
                                  color: const Color.fromARGB(255, 75, 85, 99),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 12,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          'Contactar Soporte',
                          style: GoogleFonts.roboto(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: Color.fromARGB(255, 46, 204, 112),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}