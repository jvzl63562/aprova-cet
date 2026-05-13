import 'package:flutter/material.dart';

class MaterialsScreen extends StatelessWidget {
  const MaterialsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Materiais de Estudo')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildMaterialCard(
            'Guia Completo ENCCEJA 2024',
            'PDF com todo o conteúdo programático.',
            Icons.picture_as_pdf,
            Colors.red,
          ),
          _buildMaterialCard(
            'Resumo: Leis de Trânsito (CET)',
            'Principais artigos do CTB para o concurso.',
            Icons.description,
            Colors.blue,
          ),
          _buildMaterialCard(
            'Videoaula: Matemática Básica',
            'Revisão de porcentagem e frações.',
            Icons.video_library,
            Colors.orange,
          ),
          _buildMaterialCard(
            'Simulado Anterior Resolvido',
            'Comentários sobre as questões de 2023.',
            Icons.assignment_turned_in,
            Colors.green,
          ),
        ],
      ),
    );
  }

  Widget _buildMaterialCard(String title, String subtitle, IconData icon, Color color) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      child: ListTile(
        leading: Icon(icon, color: color, size: 40),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.download),
        onTap: () {
          // Implementar download/visualização
        },
      ),
    );
  }
}
