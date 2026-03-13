import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ForgotPasswordEmail2Screen extends StatefulWidget {
  /// ✅ Email opcional (por constructor)
  final String? email;

  const ForgotPasswordEmail2Screen({
    Key? key,
    this.email,
  }) : super(key: key);

  @override
  State<ForgotPasswordEmail2Screen> createState() =>
      _ForgotPasswordEmail2ScreenState();
}

class _ForgotPasswordEmail2ScreenState
    extends State<ForgotPasswordEmail2Screen> {

  int secondsRemaining = 59;
  Timer? timer;

  /// ✅ Variable final para guardar el email recibido
  String? receivedEmail;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    /// ✅ Primero intenta obtenerlo desde arguments (Navigator)
    final args =
        ModalRoute.of(context)?.settings.arguments as String?;

    /// ✅ Si viene por arguments lo usamos
    /// Si no, usamos el del constructor
    receivedEmail = args ?? widget.email ?? 'correo@ejemplo.com';
  }

  void startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (secondsRemaining == 0) {
        timer.cancel();
      } else {
        setState(() {
          secondsRemaining--;
        });
      }
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),

      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// ✅ TITULO
            Text(
              '¡Email enviado!',
              style: GoogleFonts.roboto(
                fontSize: 30,
                fontWeight: FontWeight.w400,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              'Hemos enviado un enlace de recuperación a:',
              style: GoogleFonts.roboto(
                fontSize: 16,
                fontWeight: FontWeight.w100,
                color: const Color.fromARGB(255, 75, 85, 99),
              ),
            ),

            const SizedBox(height: 25),

            /// ✅ EMAIL MOSTRADO
            Text(
              receivedEmail ?? 'correo@ejemplo.com',
              style: GoogleFonts.roboto(
                fontSize: 16,
                color: Colors.orange,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 50),

            /// ✅ CARD INSTRUCCIONES
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 10,
                    color: Colors.black.withOpacity(0.15),
                    offset: const Offset(0, 5),
                  )
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  const Icon(
                    Icons.info,
                      color: Color(0xFF9CA3AF),
                    ),
                  

                  const SizedBox(width: 10),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Instrucciones:',
                          style: GoogleFonts.roboto(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Revisa tu bandeja de entrada y haz clic en el enlace '
                          'para restablecer tu contraseña. El enlace expira en 24 horas.',
                          style: GoogleFonts.roboto(
                            fontSize: 13,
                            color: Colors.grey[700],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const Spacer(),

            /// ✅ BOTÓN ABRIR EMAIL
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2ECC71),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  elevation: 6,
                ),
                onPressed: () {
                  
                  Navigator.pushNamed(context, '/fake-inbox');
                },
                child: Text(
                  'Abrir App de Email',
                  style: GoogleFonts.roboto(
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 14),

            /// ✅ REENVIAR EMAIL
            SizedBox(
              width: double.infinity,
              height: 55,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: secondsRemaining == 0
                    ? () {
                        setState(() {
                          secondsRemaining = 59;
                        });
                        startTimer();
                      }
                    : null,
               child: Text(
                  'Reenviar Mensaje',
                  style: GoogleFonts.roboto(
                    fontSize: 16,
                    color: const Color.fromARGB(255, 27, 26, 26),
                    fontWeight: FontWeight.w400,
                    
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            /// ✅ CONTADOR
            Center(
              child: RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: GoogleFonts.roboto(
                    color: Colors.grey,
                    fontSize: 14,
                  ),
                  children: [
                    const TextSpan(
                      text:
                          '¿No recibiste el email?\nPuedes reenviar en ',
                    ),
                    TextSpan(
                      text: '${secondsRemaining}s',
                      style: GoogleFonts.roboto(
                        color: Color(0xFFFF8A00),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}