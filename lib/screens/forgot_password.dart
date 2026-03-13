import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({Key? key}) : super(key: key);

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  int selectedOption = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '¿Olvidaste tu contraseña?',
              style: GoogleFonts.roboto(
                  fontSize: 30, fontWeight: FontWeight.w400),
            ),
            const SizedBox(height: 6),
            Text(
              'No te preocupes, te ayudaremos a recuperar el acceso a tu cuenta',
              style: GoogleFonts.roboto(
                fontSize: 16,
                fontWeight: FontWeight.w100,
                color: const Color.fromARGB(255, 75, 85, 99),
              ),
            ),
            const SizedBox(height: 50),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Selecciona cómo quieres recuperar tu cuenta:',
                    style: GoogleFonts.roboto(
                        fontWeight: FontWeight.w400, fontSize: 15),
                  ),
                  const SizedBox(height: 35),

                  _optionCard(
                    title: 'Correo electrónico',
                    subtitle:
                        'Enviaremos un enlace de recuperación a tu email',
                    icon: Icons.email,
                    value: 1,
                  ),

                  const SizedBox(height: 30),

                  _optionCard(
                    title: 'Número de teléfono',
                    subtitle:
                        'Recibirás un código SMS de verificación',
                    icon: Icons.smartphone,
                    value: 2,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 155),

            Center(
              child: Container(
                width: 400,
                decoration: BoxDecoration(
                  color: const Color(0xFF2ECC71),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: SizedBox(
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      if (selectedOption == 0) {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: const Text('Aviso'),
                            content: const Text(
                                'Seleccione un metodo de verificacion para continuar'),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                child: const Text('Aceptar'),
                              ),
                            ],
                          ),
                        );
                      } else if (selectedOption == 1) {
                        Navigator.pushNamed(context, '/forgot-email');
                      } else {
                        Navigator.pushNamed(context, '/forgot-phone');
                      }
                    },
                    child: Text(
                      'Enviar enlace de recuperación',
                      style: GoogleFonts.roboto(
                          fontWeight: FontWeight.w400,
                          fontSize: 16,
                          color: Color.fromARGB(255, 255, 255, 255)),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            Center(
              child: MouseRegion(
                cursor: SystemMouseCursors.click,
                child: GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, '/login');
                  },
                  child: RichText(
                    text: TextSpan(
                      text: '¿Recordaste tu contraseña? ',
                      style: GoogleFonts.roboto(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: Colors.black54,
                      ),
                      children: [
                        TextSpan(
                          text: 'Iniciar sesion',
                          style: GoogleFonts.roboto(
                            fontSize: 16,
                            color: Color.fromARGB(255, 255, 145, 0),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _optionCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required int value,
  }) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedOption = value;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selectedOption == value
                ? Colors.green
                : const Color(0xFFD1D5DB),
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Radio<int>(
              value: value,
              groupValue: selectedOption,
              onChanged: (v) {
                setState(() => selectedOption = v!);
              },
              activeColor: Colors.green,
              fillColor: MaterialStateProperty.resolveWith(
                (states) => const Color(0xFFD1D5DB),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(icon,
                          color: const Color(0xFF9CA3AF), size: 20),
                      const SizedBox(width: 8),
                      Text(
                        title,
                        style: GoogleFonts.roboto(
                            fontWeight: FontWeight.w500,
                            fontSize: 16),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(subtitle,
                      style: GoogleFonts.roboto(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: Colors.black54)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}