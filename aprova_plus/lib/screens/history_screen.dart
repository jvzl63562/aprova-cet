import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/app_provider.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final history = Provider.of<AppProvider>(context).history;

    return Scaffold(
      appBar: AppBar(title: const Text('Histórico de Simulados')),
      body: history.isEmpty
          ? const Center(child: Text('Você ainda não realizou nenhum simulado.'))
          : ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: history.length,
              itemBuilder: (context, index) {
                final result = history[index];
                final dateStr = DateFormat('dd/MM/yyyy HH:mm').format(result.date);
                final percentage = (result.score / result.totalQuestions) * 100;

                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: percentage >= 60 ? Colors.green : Colors.orange,
                      child: Text(
                        '${percentage.toInt()}%',
                        style: const TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ),
                    title: Text('${result.category} - ${result.subject}'),
                    subtitle: Text(dateStr),
                    trailing: Text(
                      '${result.score}/${result.totalQuestions}',
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
