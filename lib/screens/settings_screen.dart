import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SettingsScreen extends StatefulWidget {

  final String nombre;

  const SettingsScreen({Key? key, required this.nombre}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool recordatorios = true;
  bool modoOffline = false;
  bool repeticion = true;
  bool historias = true;
  bool musica = false;

  String idiomaSeleccionado = "Zapoteco";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFF9800), Color(0xFFA5D6A7)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 20),
              _header(),
              const SizedBox(height: 10),
              Expanded(
                child: Container(
                  margin: const EdgeInsets.all(16),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(40),
                  ),
                  child: ListView(
                    children: [
                      _profileSection(),
                      const SizedBox(height: 20),
                      const Divider(),

                      const SizedBox(height: 10),
                      _sectionTitle("Idioma de Aprendizaje"),
                      const SizedBox(height: 10),

                      _idiomaTile("Zapoteco", "Z"),
                      _idiomaTile("Mixteco", "M"),
                      _idiomaTile("Triqui", "T"),

                      const SizedBox(height: 25),
                      _sectionTitle("Configuración de Aprendizaje"),
                      const SizedBox(height: 10),

                      _simpleTile("Meta diaria", "15 minutos por día"),
                      _switchTile("Recordatorios", "9:00 AM, 7:00 PM", recordatorios,
                          (v) => setState(() => recordatorios = v)),
                      _switchTile("Modo offline", "Descargar lecciones", modoOffline,
                          (v) => setState(() => modoOffline = v)),

                      const SizedBox(height: 25),
                      _sectionTitle("Audio y Pronunciación"),
                      const SizedBox(height: 10),

                      _simpleTile("Velocidad de audio", "Normal"),
                      _switchTile("Repetición automática", "", repeticion,
                          (v) => setState(() => repeticion = v)),
                      _simpleTile("Micrófono sensibilidad", "Media"),

                      const SizedBox(height: 25),
                      _sectionTitle("Contenido Cultural"),
                      const SizedBox(height: 10),

                      _switchTile("Historias tradicionales", "Incluir en lecciones",
                          historias, (v) => setState(() => historias = v)),
                      _switchTile("Música regional", "Audio de fondo", musica,
                          (v) => setState(() => musica = v)),

                      const SizedBox(height: 25),
                      _sectionTitle("General"),
                      const SizedBox(height: 10),

                      _iconTile(Icons.shield, "Privacidad"),
                      _iconTile(Icons.help_outline, "Ayuda y soporte"),
                      _iconTile(Icons.info_outline, "Acerca de"),

                      const SizedBox(height: 20),
                      GestureDetector(
                        child: const Text(
                          "Cerrar sesión",
                          style: TextStyle(
                            color: Colors.red,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  // HEADER
  Widget _header() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: const Icon(Icons.close, color: Colors.white),
          ),
          const SizedBox(width: 15),
          Text(
            "Configuración",
            style: GoogleFonts.roboto(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  // PROFILE
  Widget _profileSection() {
    return Row(
      children: [
        const CircleAvatar(
          radius: 30,
          backgroundColor: Colors.orange,
          child: Text("A", style: TextStyle(color: Colors.white, fontSize: 24)),
        ),
        const SizedBox(width: 15),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.nombre,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const Text("@angelobed"),
            const SizedBox(height: 4),
            const Text("Nivel Intermedio"),
          ],
        ),
      ],
    );
  }

  // TITULO
  Widget _sectionTitle(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 16,
      ),
    );
  }

  // IDIOMA
  Widget _idiomaTile(String idioma, String inicial) {
    final seleccionado = idiomaSeleccionado == idioma;

    return GestureDetector(
      onTap: () {
        setState(() {
          idiomaSeleccionado = idioma;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: seleccionado ? Colors.orange.withOpacity(0.2) : Colors.grey[100],
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: seleccionado ? Colors.orange : Colors.grey.shade300,
          ),
        ),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor:
                  seleccionado ? Colors.orange : Colors.grey,
              child: Text(inicial,
                  style: const TextStyle(color: Colors.white)),
            ),
            const SizedBox(width: 12),
            Text(idioma),
            const Spacer(),
            if (seleccionado)
              const Icon(Icons.check, color: Colors.orange)
          ],
        ),
      ),
    );
  }

  // TILE SIMPLE
  Widget _simpleTile(String title, String subtitle) {
    return ListTile(
      title: Text(title),
      subtitle: subtitle.isNotEmpty ? Text(subtitle) : null,
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
    );
  }

  // SWITCH TILE
  Widget _switchTile(
      String title, String subtitle, bool value, Function(bool) onChanged) {
    return SwitchListTile(
      title: Text(title),
      subtitle: subtitle.isNotEmpty ? Text(subtitle) : null,
      value: value,
      activeColor: Colors.orange,
      onChanged: onChanged,
    );
  }

  // ICON TILE
  Widget _iconTile(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon, color: Colors.grey),
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
    );
  }
}