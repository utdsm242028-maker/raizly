import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ForgotPasswordPhone2Screen extends StatefulWidget {
  const ForgotPasswordPhone2Screen({Key? key}) : super(key: key);

  @override
  State<ForgotPasswordPhone2Screen> createState() =>
      _ForgotPasswordPhone2ScreenState();
}

class _ForgotPasswordPhone2ScreenState
    extends State<ForgotPasswordPhone2Screen> {

  int _secondsRemaining = 60;
  Timer? _timer;
  bool _canResend = false;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _secondsRemaining = 60;
    _canResend = false;

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining == 0) {
        setState(() {
          _canResend = true;
        });
        timer.cancel();
      } else {
        setState(() {
          _secondsRemaining--;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final String phone =
        ModalRoute.of(context)!.settings.arguments as String;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              '¡Mensaje enviado!',
              style: GoogleFonts.roboto(
                fontSize: 30,
                fontWeight: FontWeight.w400,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              'Hemos enviado un enlace de recuperación a:',
              style: GoogleFonts.roboto(
                fontSize: 16,
                fontWeight: FontWeight.w300,
                color: const Color(0xFF6B7280),
              ),
            ),

            const SizedBox(height: 25),

            Text(
              phone,
              style: GoogleFonts.roboto(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: const Color(0xFFFF8A00),
              ),
            ),

            const SizedBox(height: 50),

            /// CARD
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.15),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.info,
                    size: 20,
                    color: Color(0xFF6B7280),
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
                      'Revisa tu aplicación de mensajería y haz clic en el enlace para restablecer tu contraseña. '
                      'El enlace expira en 24 horas.',
                      style: GoogleFonts.roboto(
                        fontSize: 13,
                        fontWeight: FontWeight.w300,
                        color: const Color(0xFF6B7280),
                      ),
                    ),
                ],
                  ),
                  ),
                ],
              ),
            ),

            const Spacer(),

            /// BOTÓN VERDE (SOLO MODIFIQUÉ ESTO)
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2ECC71),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 6,
                ),
                onPressed: () {
                  Navigator.pushNamed(context, '/fake-inbox-messages');
                },
                child: Text(
                  'Abrir App de Mensajes',
                  style: GoogleFonts.roboto(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            /// BOTÓN REENVIAR
            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFFD1D5DB)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: _canResend
                    ? () {
                        _startTimer();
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

            /// TEXTO CONTADOR
            Center(
              child: _canResend
                  ? Text(
                      'Ya puedes reenviar el mensaje',
                      style: GoogleFonts.roboto(
                        fontSize: 13,
                        color: const Color(0xFF6B7280),
                      ),
                    )
                  : Text.rich(
                      TextSpan(
                        text:
                            '¿No recibiste el mensaje?\nPuedes reenviar en ',
                        style: GoogleFonts.roboto(
                          fontSize: 13,
                          fontWeight: FontWeight.w300,
                          color: const Color(0xFF6B7280),
                        ),
                        children: [
                          TextSpan(
                            text: '${_secondsRemaining}s',
                            style: GoogleFonts.roboto(
                              color: const Color(0xFFFF8A00),
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                    ),
            ),

            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}