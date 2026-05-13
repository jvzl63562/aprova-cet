import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Aprova+'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Simulados Inteligentes para ENCCEJA e CET',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 30),
            _buildMenuButton(
              context,
              'ENCCEJA',
              Icons.assignment,
              const Color(0xFF0D47A1),
              '/encceja',
            ),
            _buildMenuButton(
              context,
              'Concurso CET',
              Icons.directions_car,
              const Color(0xFF1976D2),
              '/cet',
            ),
            _buildMenuButton(
              context,
              'Meu Progresso',
              Icons.bar_chart,
              const Color(0xFF42A5F5),
              '/progress',
            ),
            _buildMenuButton(
              context,
              'Materiais Salvos',
              Icons.bookmark,
              const Color(0xFF64B5F6),
              '/materials',
            ),
            _buildMenuButton(
              context,
              'Configurações',
              Icons.settings,
              Colors.grey[600]!,
              '/settings',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuButton(BuildContext context, String title, IconData icon, Color color, String route) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      width: double.infinity,
      height: 80,
      child: ElevatedButton(
        onPressed: () => Navigator.pushNamed(context, route),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          elevation: 4,
        ),
        child: Row(
          children: [
            Icon(icon, size: 30),
            const SizedBox(width: 20),
            Text(
              title,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const Spacer(),
            const Icon(Icons.arrow_forward_ios),
          ],
        ),
      ),
    );
  }
}
