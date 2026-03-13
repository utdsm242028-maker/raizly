import 'package:flutter/material.dart';

class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Política de Privacidad',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: ScrollConfiguration(
        behavior: const ScrollBehavior().copyWith(overscroll: false),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const Center(
                  child: Text(
                    'Protegemos tu Información',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 6),

                const Center(
                  child: Text(
                    'Lee nuestras políticas de privacidad y términos de uso',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black54,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                /// ================================
                /// POLÍTICA DE PRIVACIDAD
                /// ================================
                Container(
                  width: double.infinity,
                  constraints: const BoxConstraints(
                    minHeight: 220,
                  ),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(166, 229, 231, 235),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Text(
                        'Política de Privacidad',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 10),

                      Text(
                        'Recopilamos información para brindarte una mejor experiencia. Esto incluye:',
                        style: TextStyle(
                          fontSize: 14,
                          height: 1.6,
                        ),
                      ),

                      SizedBox(height: 10),

                      Text('• Información de perfil básica'),
                      Text('• Datos de uso de la aplicación'),
                      Text('• Preferencias y configuraciones'),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                /// ================================
                /// USO DE DATOS
                /// ================================
                Container(
                  width: double.infinity,
                  constraints: const BoxConstraints(
                    minHeight: 220,
                  ),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(166, 229, 231, 235),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Text(
                        'Uso de Datos',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 10),

                      Text(
                        'Utilizamos tu información para:',
                        style: TextStyle(
                          fontSize: 14,
                          height: 1.6,
                        ),
                      ),

                      SizedBox(height: 10),

                      Text('• Personalizar tu experiencia'),
                      Text('• Mejorar nuestros servicios'),
                      Text('• Enviarte notificaciones relevantes'),
                      Text('• Garantizar la seguridad'),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                /// ================================
                /// TUS DERECHOS
                /// ================================
                Container(
                  width: double.infinity,
                  constraints: const BoxConstraints(
                    minHeight: 220,
                  ),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(166, 229, 231, 235),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Text(
                        'Tus Derechos',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 10),

                      Text(
                        'Tienes derecho a:',
                        style: TextStyle(
                          fontSize: 14,
                          height: 1.6,
                        ),
                      ),

                      SizedBox(height: 10),

                      Text('• Acceder a tu información'),
                      Text('• Corregir datos incorrectos'),
                      Text('• Eliminar tu cuenta'),
                      Text('• Limitar el procesamiento'),
                    ],
                  ),
                ),

                const SizedBox(height: 20),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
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
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      
                  const Icon(
                    Icons.info,
                      color: Color(0xFF9CA3AF),
                    ),
                    const SizedBox(width: 10),

                    Expanded(child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                      Text(
                        '¿Tienes preguntas?',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 10),

                      Text(
                        'Contáctanos en privacy@app.com',
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF34C759),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          ],
                    ))
        ),
      ),
    );
  }
}













