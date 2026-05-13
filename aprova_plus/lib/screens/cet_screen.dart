import 'package:flutter/material.dart';

class CetScreen extends StatelessWidget {
  const CetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Área Concurso CET')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSectionTitle('Simulados'),
          _buildOptionCard(context, 'Começar Simulado', Icons.play_arrow, Colors.green),
          _buildOptionCard(context, 'Simulado Fácil', Icons.sentiment_satisfied, Colors.blue),
          _buildOptionCard(context, 'Simulado Médio', Icons.sentiment_neutral, Colors.orange),
          _buildOptionCard(context, 'Simulado Difícil', Icons.sentiment_very_dissatisfied, Colors.red),
          const SizedBox(height: 20),
          _buildSectionTitle('Estudos'),
          _buildOptionCard(context, 'Materiais de Estudo', Icons.book, Colors.indigo),
          _buildOptionCard(context, 'Leis de Trânsito', Icons.gavel, Colors.brown),
          _buildOptionCard(context, 'Atualizações Recentes', Icons.new_releases, Colors.deepOrange),
          const SizedBox(height: 20),
          _buildSectionTitle('Matérias'),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              'Legislação de Trânsito', 'Português', 'Matemática', 
              'Informática', 'Raciocínio Lógico', 'Atendimento ao Público', 'Conhecimentos Gerais'
            ].map((materia) => ActionChip(
              label: Text(materia),
              onPressed: () {},
            )).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Text(
        title,
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildOptionCard(BuildContext context, String title, IconData icon, Color color) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: CircleAvatar(backgroundColor: color, child: Icon(icon, color: Colors.white)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {},
      ),
    );
  }
}
