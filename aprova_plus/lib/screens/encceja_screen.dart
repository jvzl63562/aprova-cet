import 'package:flutter/material.dart';

class EnccejaScreen extends StatelessWidget {
  const EnccejaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Área ENCCEJA')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSectionTitle('Simulados'),
          _buildOptionCard(context, 'Começar Simulado', Icons.play_arrow, Colors.green),
          _buildOptionCard(context, 'Simulado Fácil', Icons.sentiment_satisfied, Colors.blue),
          _buildOptionCard(context, 'Simulado Médio', Icons.sentiment_neutral, Colors.orange),
          _buildOptionCard(context, 'Simulado Difícil', Icons.sentiment_very_dissatisfied, Colors.red),
          _buildOptionCard(context, 'Simulado Personalizado', Icons.tune, Colors.purple),
          const SizedBox(height: 20),
          _buildSectionTitle('Estudos'),
          _buildOptionCard(context, 'Materiais de Estudo', Icons.book, Colors.indigo),
          _buildOptionCard(context, 'Provas Anteriores', Icons.history_edu, Colors.teal),
          _buildOptionCard(context, 'Questões Atualizadas', Icons.update, Colors.blueGrey),
          const SizedBox(height: 20),
          _buildSectionTitle('Matérias'),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              'Matemática', 'Português', 'História', 'Geografia', 
              'Ciências', 'Inglês', 'Filosofia', 'Sociologia', 'Redação'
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
        onTap: () {
          // Navegar para tela de simulado (será implementada na próxima fase)
        },
      ),
    );
  }
}
