import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F7),

      /// APPBAR
      appBar: AppBar(
        backgroundColor: const Color(0xFFF2F2F7),
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new,
              color: Colors.blue, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            CircleAvatar(
              radius: 18,
              backgroundColor: Colors.white,
              child: Icon(Icons.person, color: Colors.grey, size: 20),
            ),
            SizedBox(height: 4),
            Text(
              "Raizly",
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),
            ),
          ],
        ),
        actions: const [
          Icon(Icons.videocam_outlined,
              color: Colors.blue, size: 26),
          SizedBox(width: 12),
        ],
      ),

      /// BODY
      body: SafeArea(
        child: Column(
          children: [

            /// MENSAJES
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 20),
                children: [
                  const _MessageBubble(
                    text: "¡Es bueno verte de nuevo!",
                  ),
                  const SizedBox(height: 10),
                  _LinkBubble(), // 🔥 sin const
                ],
              ),
            ),

            /// INPUT
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 12, vertical: 10),
              decoration: const BoxDecoration(
                color: Color(0xFFF2F2F7),
                border: Border(
                  top: BorderSide(
                      color: Color(0xFFD1D1D6), width: 0.5),
                ),
              ),
              child: Row(
                children: [
                  const Icon(Icons.camera_alt_outlined,
                      color: Colors.grey, size: 26),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius:
                            BorderRadius.circular(25),
                      ),
                      child: const Text(
                        "iMessage",
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(Icons.mic_none,
                      color: Colors.grey, size: 26),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// MENSAJE NORMAL
class _MessageBubble extends StatelessWidget {
  final String text;
  const _MessageBubble({required this.text});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 280),
        child: Container(
          padding: const EdgeInsets.symmetric(
              horizontal: 16, vertical: 12),
          decoration: const BoxDecoration(
            color: Color(0xFFE5E5EA),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
              bottomRight: Radius.circular(20),
              bottomLeft: Radius.circular(6),
            ),
          ),
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 15,
              height: 1.3,
              color: Colors.black,
            ),
          ),
        ),
      ),
    );
  }
}

/// MENSAJE CON LINK
class _LinkBubble extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 300),
        child: Container(
          padding: const EdgeInsets.symmetric(
              horizontal: 16, vertical: 12),
          decoration: const BoxDecoration(
            color: Color(0xFFE5E5EA),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
              bottomRight: Radius.circular(20),
              bottomLeft: Radius.circular(6),
            ),
          ),
          child: RichText(
            text: TextSpan(
              style: const TextStyle(
                fontSize: 15,
                height: 1.3,
                color: Colors.black,
              ),
              children: [
                const TextSpan(text: "Haz click "),
                TextSpan(
                  text: "aquí",
                  style: const TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.w600,
                    decoration: TextDecoration.underline,
                  ),
                  recognizer: TapGestureRecognizer()
                    ..onTap = () {
                      Navigator.pushNamed(
                        context,
                        '/reset-password',
                      );
                    },
                ),
                const TextSpan(
                  text: " para recuperar tu contraseña.",
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}