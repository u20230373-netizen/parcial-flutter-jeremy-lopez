import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mi Perfil',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFC62828),
        ),
        useMaterial3: true,
        fontFamily: 'Source Sans Pro',
      ),
      home: const PerfilPage(),
    );
  }
}

class PerfilPage extends StatelessWidget {
  const PerfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F4F8),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20.0,
              vertical: 25.0,
            ),
            child: Column(
              children: [
                // TÍTULO
                const Text(
                  'Mi Perfil',
                  style: TextStyle(
                    fontSize: 24.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20.0),

                // FOTO
                const CircleAvatar(
                  radius: 55.0,
                  backgroundImage: AssetImage('imagenes/foto.png'),
                ),

                const SizedBox(height: 15.0),

                // NOMBRE
                const Text(
                  'Jeremy López',
                  style: TextStyle(
                    fontFamily: 'Pacifico',
                    fontSize: 28.0,
                  ),
                ),

                const SizedBox(height: 5.0),

                // CARRERA
                const Text(
                  'Diseño Gráfico Multimedia',
                  style: TextStyle(
                    fontFamily: 'Source Sans Pro',
                    fontSize: 16.0,
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 10.0),

                // LÍNEA
                SizedBox(
                  width: 150.0,
                  child: Divider(
                    thickness: 2.0,
                    color: const Color(0xFFC62828),
                  ),
                ),

                const SizedBox(height: 15.0),

                // SOBRE MÍ
                _infoCard(
                  icon: Icons.person_outline,
                  title: 'Sobre mí',
                  text:
                  'Soy estudiante de Diseño Gráfico Multimedia, apasionado por la creatividad y la comunicación visual. Me encanta crear nuevas ideas, experimentar con diferentes estilos y transformar conceptos en propuestas visuales atractivas.',
                ),

                const SizedBox(height: 15.0),

                // EDUCACIÓN
                _infoCard(
                  icon: Icons.school_outlined,
                  title: 'Educación',
                  text:
                  'Universidad Autónoma de Santa Ana (UNASA)\nDiseño Gráfico Multimedia\nSéptimo semestre',
                ),

                const SizedBox(height: 15.0),

                // HABILIDADES
                _infoCard(
                  icon: Icons.auto_awesome_outlined,
                  title: 'Habilidades',
                  text: '',
                  child: Column(
                    children: [
                      _skillRow('Adobe Illustrator', 0.80),
                      const SizedBox(height: 10.0),
                      _skillRow('Adobe After Effects', 0.90),
                      const SizedBox(height: 10.0),
                      _skillRow('Adobe InDesign', 0.90),
                    ],
                  ),
                ),

                const SizedBox(height: 15.0),

                // CONTACTO
                _infoCard(
                  icon: Icons.contact_mail_outlined,
                  title: 'Contacto',
                  text: '',
                  child: Column(
                    children: [
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Icon(
                          Icons.phone,
                          color: const Color(0xFFC62828),
                        ),
                        title: const Text('64498653'),
                      ),
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Icon(
                          Icons.email,
                          color: const Color(0xFFC62828),
                        ),
                        title: const Text(
                          'lopezjeremy086@gmail.com',
                        ),
                      ),
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Icon(
                          Icons.camera_alt_outlined,
                          color: const Color(0xFFC62828),
                        ),
                        title: const Text('Instagram: danny__lz_'),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20.0),

                // BOTÓN
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.favorite),
                    label: const Text(
                      'Conoce mi trabajo',
                      style: TextStyle(fontSize: 16.0),
                    ),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        vertical: 15.0,
                      ),
                      backgroundColor: const Color(0xFFC62828),
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static Widget _infoCard({
    required IconData icon,
    required String title,
    required String text,
    Widget? child,
  }) {
    return Card(
      elevation: 3.0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.0),
      ),
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  icon,
                  color: const Color(0xFFC62828),
                ),
                const SizedBox(width: 10.0),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18.0,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFFC62828),
                  ),
                ),
              ],
            ),
            if (text.isNotEmpty) ...[
              const SizedBox(height: 10.0),
              Text(
                text,
                style: const TextStyle(
                  fontSize: 14.0,
                  height: 1.4,
                ),
              ),
            ],
            if (child != null) ...[
              const SizedBox(height: 10.0),
              child,
            ],
          ],
        ),
      ),
    );
  }

  static Widget _skillRow(String name, double percentage) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              name,
              style: const TextStyle(
                fontSize: 14.0,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              '${(percentage * 100).toInt()}%',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 5.0),
        LinearProgressIndicator(
          value: percentage,
          minHeight: 7.0,
          borderRadius: BorderRadius.circular(10.0),
        ),
      ],
    );
  }
}