import '../models/question.dart';

final List<Question> initialQuestions = [
  // ENCCEJA - Matemática
  Question(
    text: "Qual é o resultado de 25% de 200?",
    options: ["25", "50", "75", "100"],
    correctAnswerIndex: 1,
    category: "ENCCEJA",
    subject: "Matemática",
    difficulty: "Fácil",
  ),
  Question(
    text: "Se um triângulo tem base 10cm e altura 5cm, qual sua área?",
    options: ["15cm²", "25cm²", "50cm²", "100cm²"],
    correctAnswerIndex: 1,
    category: "ENCCEJA",
    subject: "Matemática",
    difficulty: "Médio",
  ),
  // ENCCEJA - Português
  Question(
    text: "Qual a função da vírgula na frase: 'João, venha aqui'?",
    options: ["Separar aposto", "Separar vocativo", "Indicar enumeração", "Substituir verbo"],
    correctAnswerIndex: 1,
    category: "ENCCEJA",
    subject: "Português",
    difficulty: "Fácil",
  ),
  // CET - Legislação de Trânsito
  Question(
    text: "Qual a velocidade máxima permitida em vias locais onde não houver sinalização?",
    options: ["30 km/h", "40 km/h", "60 km/h", "80 km/h"],
    correctAnswerIndex: 0,
    category: "CET",
    subject: "Legislação de Trânsito",
    difficulty: "Fácil",
  ),
  Question(
    text: "A placa R-1 indica:",
    options: ["Dê a preferência", "Pare", "Proibido estacionar", "Sentido obrigatório"],
    correctAnswerIndex: 1,
    category: "CET",
    subject: "Legislação de Trânsito",
    difficulty: "Fácil",
  ),
  // Adicionar mais questões conforme necessário para preencher o app inicial
];
