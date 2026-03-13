import 'package:flutter/material.dart';

class EmailDetailScreen extends StatelessWidget {
  const EmailDetailScreen({super.key});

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
        actions: const [
          Icon(Icons.archive_outlined, color: Colors.black),
          SizedBox(width: 18),
          Icon(Icons.delete_outline, color: Colors.black),
          SizedBox(width: 18),
          Icon(Icons.mail_outline, color: Colors.black),
          SizedBox(width: 18),
          Icon(Icons.more_vert, color: Colors.black),
          SizedBox(width: 12),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// SUBJECT
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "Correo de confirmación\npara la recuperación de contraseña",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            const SizedBox(height: 18),

            /// SENDER INFO
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  const CircleAvatar(
                    radius: 22,
                    backgroundImage: NetworkImage(
                        "https://cdn-icons-png.flaticon.com/512/847/847969.png"),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          "RaízlyAppMovil",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          "to me",
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Text(
                    "march 2th",
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(width: 8),
                  const Icon(Icons.reply, size: 20),
                  const SizedBox(width: 8),
                  const Icon(Icons.more_vert, size: 20),
                ],
              ),
            ),

            const SizedBox(height: 24),

            /// BODY TEXT
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "Da click en el siguiente enlace para cambiar la contraseña",
                style: TextStyle(fontSize: 15),
              ),
            ),

            const SizedBox(height: 14),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GestureDetector(
                onTap: () {
                  Navigator.pushNamed(context, '/reset-password');
                },
                child: const Text(
                  "Recuperar contraseña",
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.blue,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            /// IMAGE SECTION
            Container(
              width: double.infinity,
              height: 520,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFFFF9800),
                    Color(0xFFFFC107),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: Center(
                 child: Image.asset(
                   'lib/assets/images/raizly_mono.png', // <-- CORREGIDO
                   height: 300,
                 ),
               ),
              ),
            
          ],
        ),
      ),
    );
  }
}