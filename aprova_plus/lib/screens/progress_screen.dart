import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final history = Provider.of<AppProvider>(context).history;
    
    int totalQuestions = 0;
    int totalCorrect = 0;
    for (var res in history) {
      totalQuestions += res.totalQuestions;
      totalCorrect += res.score;
    }
    
    final avgScore = totalQuestions > 0 ? (totalCorrect / totalQuestions) * 100 : 0.0;

    return Scaffold(
      appBar: AppBar(title: const Text('Meu Progresso')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildStatCard(
              'Média Geral',
              '${avgScore.toStringAsFixed(1)}%',
              Icons.trending_up,
              Colors.blue,
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    'Simulados',
                    '${history.length}',
                    Icons.assignment,
                    Colors.orange,
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: _buildStatCard(
                    'Questões',
                    '$totalQuestions',
                    Icons.question_answer,
                    Colors.green,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),
            const Text(
              'Evolução por Categoria',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            _buildCategoryProgress('ENCCEJA', history),
            const SizedBox(height: 15),
            _buildCategoryProgress('CET', history),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.5)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 40),
          const SizedBox(height: 10),
          Text(value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color)),
          Text(title, style: TextStyle(color: color.withOpacity(0.8))),
        ],
      ),
    );
  }

  Widget _buildCategoryProgress(String category, List<dynamic> history) {
    final catHistory = history.where((h) => h.category == category).toList();
    int catTotal = 0;
    int catCorrect = 0;
    for (var res in catHistory) {
      catTotal += (res.totalQuestions as int);
      catCorrect += (res.score as int);
    }
    final catAvg = catTotal > 0 ? catCorrect / catTotal : 0.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(category, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 5),
        LinearProgressIndicator(
          value: catAvg,
          minHeight: 15,
          borderRadius: BorderRadius.circular(10),
          backgroundColor: Colors.grey[300],
          color: category == 'ENCCEJA' ? Colors.blue : Colors.orange,
        ),
        const SizedBox(height: 5),
        Text('${(catAvg * 100).toStringAsFixed(1)}% de acerto'),
      ],
    );
  }
}
