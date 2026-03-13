
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'all_users_screen.dart';

class ActivityScreen extends StatelessWidget {
  const ActivityScreen({super.key});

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

                      /// CERRAR
                      const Icon(Icons.close),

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
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AllUsersScreen(),
            ),
          );
        },
        child: const Text(
          "Ver todos",
          style: TextStyle(color: Colors.grey),
        ),
      ),
    ),
  ],
),
                      const SizedBox(height: 20),

                      /// USUARIOS
                      _userItem(
                        "María González",
                        "Zapoteco - Racha: 15 días",
                        "Activo",
                        "Hace 2h",
                        true,
                        "https://randomuser.me/api/portraits/women/44.jpg",
                      ),

                      _userItem(
                        "Carlos Mendoza",
                        "Mixe - Racha: 8 días",
                        "Activo",
                        "Hace 1h",
                        true,
                        "https://randomuser.me/api/portraits/men/32.jpg",
                      ),

                      _userItem(
                        "Ana Jiménez",
                        "Triqui - Racha: 22 días",
                        "Inactivo",
                        "Hace 1d",
                        false,
                        "https://randomuser.me/api/portraits/women/65.jpg",
                      ),

                      const SizedBox(height: 30),

                      /// ACTIVIDAD
                      const Text(
                        "Actividad semanal",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 20),

                      Expanded(child: _chart()),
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

  /// ITEM USUARIO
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
                Text(subtitle,
                    style: const TextStyle(
                        fontSize: 12, color: Colors.grey)),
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
                    fontSize: 11, color: Colors.grey),
              ),
            ],
          )
        ],
      ),
    );
  }

  /// GRAFICA
  static Widget _chart() {
  return LineChart(
    LineChartData(
      gridData: FlGridData(show: true),
      borderData: FlBorderData(show: false),
      titlesData: FlTitlesData(show: true),
      lineBarsData: [
        LineChartBarData(
          spots: const [
            FlSpot(0, 320),
            FlSpot(1, 450),
            FlSpot(2, 390),
            FlSpot(3, 520),
            FlSpot(4, 480),
            FlSpot(5, 380),
            FlSpot(6, 350),
          ],
          isCurved: true,
          barWidth: 3,
          color: Colors.brown,
          dotData: FlDotData(show: false),
        ),
      ],
    ),
  );
}
}