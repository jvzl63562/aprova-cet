import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/question.dart';
import '../providers/app_provider.dart';
import 'result_screen.dart';

class QuizScreen extends StatefulWidget {
  final String category;
  final String? subject;
  final String? difficulty;

  const QuizScreen({
    super.key,
    required this.category,
    this.subject,
    this.difficulty,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  List<Question> _questions = [];
  int _currentIndex = 0;
  int _score = 0;
  int? _selectedOption;
  bool _isAnswered = false;
  late Timer _timer;
  int _secondsElapsed = 0;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadQuestions();
    _startTimer();
  }

  void _loadQuestions() async {
    final provider = Provider.of<AppProvider>(context, listen: false);
    _questions = await provider.generateQuiz(
      category: widget.category,
      subject: widget.subject,
      difficulty: widget.difficulty,
    );
    setState(() => _isLoading = false);
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() => _secondsElapsed++);
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  void _submitAnswer() {
    if (_selectedOption == null) return;
    
    setState(() {
      _isAnswered = true;
      if (_selectedOption == _questions[_currentIndex].correctAnswerIndex) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    if (_currentIndex < _questions.length - 1) {
      setState(() {
        _currentIndex++;
        _selectedOption = null;
        _isAnswered = false;
      });
    } else {
      _finishQuiz();
    }
  }

  void _finishQuiz() {
    final result = QuizResult(
      category: widget.category,
      subject: widget.subject ?? 'Geral',
      score: _score,
      totalQuestions: _questions.length,
      date: DateTime.now(),
    );
    
    Provider.of<AppProvider>(context, listen: false).saveResult(result);
    
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => ResultScreen(result: result),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) return const Scaffold(body: Center(child: CircularProgressIndicator()));
    if (_questions.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Simulado')),
        body: const Center(child: Text('Nenhuma questão encontrada para este filtro.')),
      );
    }

    final question = _questions[_currentIndex];
    final progress = (_currentIndex + 1) / _questions.length;

    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.category} - ${_currentIndex + 1}/${_questions.length}'),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Text(
                '${(_secondsElapsed ~/ 60).toString().padLeft(2, '0')}:${(_secondsElapsed % 60).toString().padLeft(2, '0')}',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          LinearProgressIndicator(value: progress, minHeight: 8),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Assunto: ${question.subject}',
                    style: TextStyle(color: Colors.grey[600], fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    question.text,
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 30),
                  ...List.generate(question.options.length, (index) {
                    Color? cardColor;
                    if (_isAnswered) {
                      if (index == question.correctAnswerIndex) {
                        cardColor = Colors.green[100];
                      } else if (index == _selectedOption) {
                        cardColor = Colors.red[100];
                      }
                    } else if (_selectedOption == index) {
                      cardColor = Theme.of(context).primaryColor.withOpacity(0.1);
                    }

                    return Card(
                      color: cardColor,
                      margin: const EdgeInsets.only(bottom: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(
                          color: _selectedOption == index ? Theme.of(context).primaryColor : Colors.transparent,
                          width: 2,
                        ),
                      ),
                      child: ListTile(
                        leading: CircleAvatar(
                          child: Text(String.fromCharCode(65 + index)),
                        ),
                        title: Text(question.options[index]),
                        onTap: _isAnswered ? null : () => setState(() => _selectedOption = index),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: _selectedOption == null ? null : (_isAnswered ? _nextQuestion : _submitAnswer),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).primaryColor,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: Text(
                  _isAnswered ? (_currentIndex == _questions.length - 1 ? 'Finalizar' : 'Próxima') : 'Confirmar Resposta',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
