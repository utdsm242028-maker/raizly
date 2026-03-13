import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({Key? key}) : super(key: key);

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  bool _acceptTerms = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;

    if (!_acceptTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Debes aceptar los términos y condiciones'),
        ),
      );
      return;
    }

    if (_passwordController.text != _confirmPasswordController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Las contraseñas no coinciden'),
        ),
      );
      return;
    }

    try {
      final response = await http.post(
  Uri.parse('http://127.0.0.1:8000/api/register'),
  headers: {"Content-Type": "application/json"},
  body: jsonEncode({
    "nombre": _nameController.text,
    "email": _emailController.text,
    "password": _passwordController.text,
    "telefono": _phoneController.text,
  }),
);

      final data = jsonDecode(response.body);

      if (data["success"] == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Cuenta creada correctamente'),
          ),
        );

        Navigator.pushReplacementNamed(context, '/profile');
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Error al registrar usuario'),
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No se pudo conectar al servidor'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            Text(
              'Únete a Raízly',
              style: GoogleFonts.roboto(
                fontSize: 30,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Crea tu cuenta y comienza tu viaje',
              style: GoogleFonts.roboto(
                fontSize: 16,
                fontWeight: FontWeight.w100,
                color: const Color(0xFF4B5563),
              ),
            ),
            const SizedBox(height: 30),

            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 20,
                    spreadRadius: 2,
                    offset: const Offset(0, 10),
                  )
                ],
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Text(
                     'Nombre completo',
                     style: GoogleFonts.roboto(
                       fontSize: 14,
                       fontWeight: FontWeight.w400,
                       color: const Color.fromARGB(255, 0, 0, 0),
                     ),
                   ),
                    const SizedBox(height: 6),
                    _buildField(_nameController, 'Tu nombre completo', Icons.person),

                    const SizedBox(height: 16),

                    Text('Correo electrónico',
                    style: GoogleFonts.roboto(
                       fontSize: 14,
                       fontWeight: FontWeight.w400,
                       color: const Color.fromARGB(255, 0, 0, 0),
                     ),
                    ),
                    const SizedBox(height: 6),
                    _buildField(_emailController, 'tu@email.com', Icons.email),

                    const SizedBox(height: 16),

                    Text('Teléfono',
                    style: GoogleFonts.roboto(
                       fontSize: 14,
                       fontWeight: FontWeight.w400,
                       color: const Color.fromARGB(255, 0, 0, 0),
                     ),
                    ),
                    const SizedBox(height: 6),
                    _buildField(_phoneController, '+1 234 567 8900', Icons.phone),

                    const SizedBox(height: 16),

                    Text('Contraseña',
                    style: GoogleFonts.roboto(
                       fontSize: 14,
                       fontWeight: FontWeight.w400,
                       color: const Color.fromARGB(255, 0, 0, 0),
                     ),
                    ),
                    const SizedBox(height: 6),
                    _buildPasswordField(
                      _passwordController,
                      'Mínimo 8 caracteres',
                      _obscurePassword,
                      () {
                        setState(() {
                          _obscurePassword = !_obscurePassword;
                        });
                      },
                    ),

                    const SizedBox(height: 16),

                    Text('Confirmar contraseña',
                    style: GoogleFonts.roboto(
                       fontSize: 14,
                       fontWeight: FontWeight.w400,
                       color: const Color.fromARGB(255, 0, 0, 0),
                     ),
                    ),
                    const SizedBox(height: 6),
                    _buildPasswordField(
                      _confirmPasswordController,
                      'Repite tu contraseña',
                      _obscureConfirmPassword,
                      () {
                        setState(() {
                          _obscureConfirmPassword =
                              !_obscureConfirmPassword;
                        });
                      },
                    ),

                    const SizedBox(height: 20),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Checkbox(
                          value: _acceptTerms,
                          activeColor: const Color(0xFF34C759),
                          onChanged: (value) {
                            setState(() {
                              _acceptTerms = value!;
                            });
                          },
                        ),
                        Expanded(
                          child: RichText(
                            text: TextSpan(
                              style: const TextStyle(
                                  color: Colors.black54, fontSize: 13),
                              children: [
                                TextSpan(text: 'Acepto los ',
                                style: GoogleFonts.roboto(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400, 
                                  color: Color.fromARGB(255, 75, 85, 99)
                                  )
                                ),
                                TextSpan(
                                  text: 'Términos y Condiciones',
                                  style: GoogleFonts.roboto(
                                    color: Color.fromARGB(255, 255, 145, 0),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12
                                  ),
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () {
                                      Navigator.pushNamed(context, '/terms');
                                    },
                                ),
                                TextSpan(text: ' y la ',
                                style: GoogleFonts.roboto(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400, 
                                  color: Color.fromARGB(255, 75, 85, 99)
                                  )
                                ),
                                TextSpan(
                                  text: 'Política de Privacidad',
                                 style: GoogleFonts.roboto(
                                    color: Color.fromARGB(255, 255, 145, 0),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12
                                  ),
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () {
                                      Navigator.pushNamed(context, '/privacy');
                                    },
                                ),
                                TextSpan(text: ' de Raízly',
                                style: GoogleFonts.roboto(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400, 
                                  color: Color.fromARGB(255, 75, 85, 99)
                                  )
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _register,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 46, 204, 112),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: Text(
                  'Crear cuenta',
                  style: GoogleFonts.roboto(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            Center(
  child: GestureDetector(
    onTap: () {
      Navigator.pushReplacementNamed(context, '/profile');
    },
    child: RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        text: '¿Ya tienes una cuenta? ',
        style: GoogleFonts.roboto(
          fontSize: 16,
          fontWeight: FontWeight.w300,
          color: const Color.fromARGB(255, 75, 85, 99),
        ),
        children: [
          TextSpan(
            text: 'Inicia sesión',
            style: GoogleFonts.roboto(
              color: const Color.fromARGB(255, 255, 145, 0),
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    ),
  ),
),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // ✅ CORREGIDO
  Widget text(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w500,
        color: Color(0xFF374151),
      ),
    );
  }

  Widget _buildField(
    TextEditingController controller,
    String hint,
    IconData icon,
  ) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Icon(
          icon,
          color: const Color(0xFF9CA3AF),
          size: 22,
        ),
        filled: true,
        fillColor: const Color(0xFFF2F2F2),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildPasswordField(
    TextEditingController controller,
    String hint,
    bool obscure,
    VoidCallback toggle,
  ) {
    return TextFormField(
      controller: controller,
      obscureText: obscure,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: const Icon(
          Icons.lock,
          color: Color(0xFF9CA3AF),
          size: 22,
        ),
        suffixIcon: IconButton(
          icon: Icon(
            obscure ? Icons.visibility_off : Icons.visibility,
            color: const Color(0xFF9CA3AF),
            size: 22,
          ),
          onPressed: toggle,
        ),
        filled: true,
        fillColor: const Color(0xFFF2F2F2),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}