import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/question.dart';
import '../services/database_service.dart';
import '../data/initial_data.dart';

class AppProvider with ChangeNotifier {
  bool _isDarkMode = false;
  bool get isDarkMode => _isDarkMode;

  final DatabaseService _dbService = DatabaseService();
  List<QuizResult> _history = [];
  List<QuizResult> get history => _history;

  AppProvider() {
    _loadSettings();
    _initData();
    loadHistory();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    _isDarkMode = prefs.getBool('isDarkMode') ?? false;
    notifyListeners();
  }

  Future<void> toggleDarkMode() async {
    _isDarkMode = !_isDarkMode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkMode', _isDarkMode);
    notifyListeners();
  }

  Future<void> _initData() async {
    final questions = await _dbService.getQuestions(limit: 1);
    if (questions.isEmpty) {
      for (var q in initialQuestions) {
        await _dbService.insertQuestion(q);
      }
    }
  }

  Future<void> loadHistory() async {
    _history = await _dbService.getResults();
    notifyListeners();
  }

  Future<void> saveResult(QuizResult result) async {
    await _dbService.insertResult(result);
    await loadHistory();
  }

  Future<List<Question>> generateQuiz({String? category, String? subject, String? difficulty, int count = 10}) async {
    return await _dbService.getQuestions(
      category: category,
      subject: subject,
      difficulty: difficulty,
      limit: count,
    );
  }
}
