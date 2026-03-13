import 'package:flutter/material.dart';
import 'email_detail_screen.dart';

class FakeEmailInboxScreen extends StatelessWidget {
  const FakeEmailInboxScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        toolbarHeight: 85,
        automaticallyImplyLeading: false,
        title: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Container(
            height: 48,
            decoration: BoxDecoration(
              color: const Color(0xFFE8EAED),
              borderRadius: BorderRadius.circular(28),
            ),
            child: Row(
              children: const [
                SizedBox(width: 16),
                Icon(Icons.menu, color: Color(0xFF5F6368)),
                SizedBox(width: 16),
                Text(
                  "Search in mail",
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xFF5F6368),
                  ),
                ),
                Spacer(),
                CircleAvatar(
                  radius: 16,
                  backgroundImage:
                      NetworkImage("https://i.pravatar.cc/150?img=3"),
                ),
                SizedBox(width: 12),
              ],
            ),
          ),
        ),
      ),

      body: ListView(
        padding: EdgeInsets.zero,
        children: [

          const SizedBox(height: 4),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              "Primary",
              style: TextStyle(
                fontSize: 13,
                color: Color(0xFF5F6368),
              ),
            ),
          ),

          const SizedBox(height: 8),

          _buildCategory(
            icon: Icons.people,
            iconColor: const Color(0xFF1A73E8),
            title: "Social",
            subtitle: "Twitter, Twitter Message",
            badgeColor: const Color(0xFF1A73E8),
            badgeText: "2 new",
          ),

          _buildCategory(
            icon: Icons.local_offer,
            iconColor: const Color(0xFF188038),
            title: "Promotions",
            subtitle: "Netflix New Arrivals, Bank",
            badgeColor: const Color(0xFF188038),
            badgeText: "99+ new",
          ),

          const SizedBox(height: 8),

          _buildEmail(
            context: context,
            sender: "Raízly",
            subject: "Cambiar contraseña",
            preview: "Confirma para cambiar contraseña.",
            time: "11:27 pm",
            image:
                "https://cdn-icons-png.flaticon.com/512/847/847969.png",
            unread: true,
            starred: true,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const EmailDetailScreen(),
                ),
              );
            },
          ),

          _buildEmail(
            context: context,
            sender: "Stephanie Everhill",
            subject: "When do we meet again?",
            preview:
                "I would meet at the Western Mall if you..",
            time: "11:27 pm",
            image: "https://i.pravatar.cc/150?img=5",
          ),

          _buildEmail(
            context: context,
            sender: "Random Bank Online",
            subject: "Random Bank Account Balance Update",
            preview:
                "Time to check your bank information an..",
            time: "June 19",
            letter: "R",
          ),

          _buildEmail(
            context: context,
            sender: "Taylor Grey",
            subject: "Timesheet nextweek?",
            preview:
                "Hey what was our timesheet that was for..",
            time: "May 6",
            image: "https://i.pravatar.cc/150?img=8",
            starred: true,
          ),

          _buildEmail(
            context: context,
            sender: "UniqueYou by SecretKissShop",
            subject: "Learn new Tricks",
            preview:
                "Now is great time to shop great new fash..",
            time: "May 6",
            image: "https://i.pravatar.cc/150?img=9",
          ),
        ],
      ),

      bottomNavigationBar: Container(
        height: 70,
        color: Colors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFFD2E3FC),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Stack(
                alignment: Alignment.topRight,
                children: [
                  const Icon(Icons.mail, color: Color(0xFF1A73E8)),
                  Positioned(
                    right: -2,
                    top: -2,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: const Text(
                        "10",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),

            const Icon(Icons.videocam_outlined,
                color: Color(0xFF5F6368)),
          ],
        ),
      ),
    );
  }

  static Widget _buildCategory({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    required Color badgeColor,
    required String badgeText,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Row(
        children: [

          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor),
          ),

          const SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontWeight: FontWeight.w600)),
                const SizedBox(height: 2),
                Text(subtitle,
                    style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF5F6368))),
              ],
            ),
          ),

          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: badgeColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              badgeText,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 11),
            ),
          )
        ],
      ),
    );
  }

  static Widget _buildEmail({
    required BuildContext context,
    required String sender,
    required String subject,
    required String preview,
    required String time,
    String? image,
    String? letter,
    bool unread = false,
    bool starred = false,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding:
            const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            CircleAvatar(
              radius: 22,
              backgroundImage:
                  image != null ? NetworkImage(image) : null,
              backgroundColor:
                  image == null ? Colors.brown : null,
              child: image == null
                  ? Text(letter ?? "",
                      style: const TextStyle(
                          color: Colors.white))
                  : null,
            ),

            const SizedBox(width: 16),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          sender,
                          style: TextStyle(
                            fontWeight: unread
                                ? FontWeight.bold
                                : FontWeight.w500,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        time,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF5F6368),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(subject,
                      style: const TextStyle(
                          fontWeight: FontWeight.w500)),
                  const SizedBox(height: 2),
                  Text(
                    preview,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        color: Color(0xFF5F6368)),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 8),

            Align(
              alignment: Alignment.topCenter,
              child: Icon(
                starred ? Icons.star : Icons.star_border,
                color: starred
                    ? const Color(0xFFF4B400)
                    : const Color(0xFF5F6368),
              ),
            ),
          ],
        ),
      ),
    );
  }
}