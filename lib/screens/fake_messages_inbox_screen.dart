import 'package:flutter/material.dart';
import 'chat_screen.dart';

class FakeMessagesInboxScreen extends StatelessWidget {
  const FakeMessagesInboxScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      body: SafeArea(
        child: Column(
          children: [

            const SizedBox(height: 6),

            /// TOP BAR
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                height: 44,
                child: Stack(
                  alignment: Alignment.center,
                  children: [

                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Filters",
                        style: TextStyle(
                          color: Color(0xFF007AFF),
                          fontSize: 17,
                        ),
                      ),
                    ),

                    const Text(
                      "Messages",
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    Align(
                      alignment: Alignment.centerRight,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.more_horiz,
                              color: Color(0xFF007AFF)),
                          SizedBox(width: 16),
                          Icon(Icons.edit,
                              color: Color(0xFF007AFF)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 10),

            /// SEARCH BAR
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                height: 36,
                decoration: BoxDecoration(
                  color: const Color(0xFFE5E5EA),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: const [
                    SizedBox(width: 10),
                    Icon(Icons.search,
                        size: 18, color: Color(0xFF8E8E93)),
                    SizedBox(width: 6),
                    Text(
                      "Search",
                      style: TextStyle(
                        color: Color(0xFF8E8E93),
                        fontSize: 15,
                      ),
                    ),
                    Spacer(),
                    Icon(Icons.mic,
                        size: 18, color: Color(0xFF8E8E93)),
                    SizedBox(width: 10),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// STORIES (ahora con imágenes locales)
            SizedBox(
  height: 100,
  child: Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: const [

      _StoryAvatar(
        image: "lib/assets/images/contacto2.png",
        name: "Daniel",
        isAsset: true,
      ),

      SizedBox(width: 20),

      _StoryAvatar(
        image: "lib/assets/images/contacto1.png",
        name: "Laura",
        isAsset: true,
      ),

      SizedBox(width: 20),

      _StoryAvatar(
        image: "lib/assets/images/user3.png",
        name: "Cooking!",
        isAsset: true,
      ),

    ],
  ),
),
            SizedBox(height: 8),

            const Divider(
              thickness: 0.5,
              color: Color(0xFFD1D1D6),
            ),

            /// MESSAGE LIST
            Expanded(
              child: ListView(
                children: [

                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ChatScreen(),
                        ),
                      );
                    },
                    child: const _MessageTile(
                      image: "lib/assets/images/raizly_mono.png",
                      name: "Raízly",
                      message:
                          "Haz click en el enlace para recuperar contraseña",
                      time: "9:41 AM",
                      isAsset: true,
                    ),
                  ),

                  const _IOSDivider(),

                  const _MessageTile(
                    image: "lib/assets/images/contacto1.png",
                    name: "Laura",
                    message: "Message preview...",
                    time: "9:41 AM",
                    isAsset: true,
                  ),

                  const _IOSDivider(),

                  const _MessageTile(
                    image: "lib/assets/images/contacto2.png",
                    name: "Daniel",
                    message: "Message preview...",
                    time: "9:41 AM",
                    isAsset: true,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StoryAvatar extends StatelessWidget {
  final String image;
  final String name;
  final bool isAsset;

  const _StoryAvatar({
    required this.image,
    required this.name,
    this.isAsset = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 20),
      child: Column(
        children: [
          CircleAvatar(
            radius: 37,
            backgroundImage: isAsset
                ? AssetImage(image)
                : NetworkImage(image) as ImageProvider,
          ),
          const SizedBox(height: 6),
          SizedBox(
            width: 70,
            child: Text(
              name,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF8E8E93),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MessageTile extends StatelessWidget {
  final String? image;
  final String name;
  final String message;
  final String time;
  final bool isAsset;

  const _MessageTile({
    this.image,
    required this.name,
    required this.message,
    required this.time,
    this.isAsset = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          CircleAvatar(
            radius: 24,
            backgroundImage: image != null
                ? (isAsset
                    ? AssetImage(image!) as ImageProvider
                    : NetworkImage(image!))
                : null,
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight:
                            FontWeight.w600,
                      ),
                    ),
                    Text(
                      time,
                      style: const TextStyle(
                        fontSize: 13,
                        color:
                            Color(0xFF8E8E93),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  message,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF8E8E93),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 6),

          const Icon(Icons.chevron_right,
              color: Color(0xFFC7C7CC)),
        ],
      ),
    );
  }
}

class _IOSDivider extends StatelessWidget {
  const _IOSDivider();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.only(left: 78),
      child: Divider(
        thickness: 0.5,
        color: Color(0xFFD1D1D6),
      ),
    );
  }
}