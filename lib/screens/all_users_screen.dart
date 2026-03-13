import 'package:flutter/material.dart';

class AllUsersScreen extends StatelessWidget {
  const AllUsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFFF8A00),
              Color(0xFF9BE7C4),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: SafeArea(
          child: Column(
            children: [

              const SizedBox(height: 10),

              Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(35),
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      /// BOTON CERRAR
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: const Icon(Icons.close),
                      ),

                      const SizedBox(height: 10),

                      /// TITULO
                      Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [
    const Text(
      "Usuarios recientes",
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),

    MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {
          // aquí después puedes poner la función para borrar usuarios
        },
        child: const Icon(
          Icons.delete_outline,
          color: Colors.black54,
        ),
      ),
    ),
  ],
),

                      const SizedBox(height: 20),

                      /// BUSCADOR
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: const TextField(
                          decoration: InputDecoration(
                            hintText: "Usuario",
                            border: InputBorder.none,
                            icon: Icon(Icons.search),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      Expanded(
                        child: ListView(
                          children: [

                            _userItem(
                              "María González",
                              "Zapoteco • Racha: 15 días",
                              "Activo",
                              "Hace 1h",
                              true,
                              "https://randomuser.me/api/portraits/women/44.jpg",
                            ),

                            _userItem(
                              "Carlos Mendoza",
                              "Mixe • Racha: 8 días",
                              "Activo",
                              "Hace 2h",
                              true,
                              "https://randomuser.me/api/portraits/men/32.jpg",
                            ),

                            _userItem(
                              "Ana Jiménez",
                              "Triqui • Racha: 22 días",
                              "Activo",
                              "Hace 4h",
                              true,
                              "https://randomuser.me/api/portraits/women/65.jpg",
                            ),

                            _userItem(
                              "Emanuel López",
                              "Mixe • Racha: 5 días",
                              "Activo",
                              "Hace 5h",
                              true,
                              "https://randomuser.me/api/portraits/men/12.jpg",
                            ),

                            _userItem(
                              "Sofía Carrasco",
                              "Triqui • Racha: 19 días",
                              "Activo",
                              "Hace 6h",
                              true,
                              "https://randomuser.me/api/portraits/women/12.jpg",
                            ),

                            _userItem(
                              "Eduardo Martinez",
                              "Mixe • Racha: 2 días",
                              "Activo",
                              "Hace 12h",
                              true,
                              "https://randomuser.me/api/portraits/men/15.jpg",
                            ),

                            _userItem(
                              "María Hernández",
                              "Triqui • Racha: 11 días",
                              "Inactivo",
                              "Hace 1d",
                              false,
                              "https://randomuser.me/api/portraits/women/21.jpg",
                            ),

                            _userItem(
                              "Alma Juarez",
                              "Triqui • Racha: 12 días",
                              "Inactivo",
                              "Hace 2d",
                              false,
                              "https://randomuser.me/api/portraits/women/30.jpg",
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 15),

              /// NAVBAR
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 30),
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(40),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: const [
                    Icon(Icons.home_outlined, color: Colors.orange),
                    Icon(Icons.menu_book_outlined, color: Colors.orange),
                    Icon(Icons.emoji_events_outlined, color: Colors.orange),
                    Icon(Icons.person_outline, color: Colors.orange),
                  ],
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _userItem(
      String name,
      String subtitle,
      String status,
      String time,
      bool active,
      String image) {

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [

          CircleAvatar(
            radius: 22,
            backgroundImage: NetworkImage(image),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                status,
                style: TextStyle(
                  color: active ? Colors.green : Colors.orange,
                  fontSize: 12,
                ),
              ),
              Text(
                time,
                style: const TextStyle(
                  fontSize: 11,
                  color: Colors.grey,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}