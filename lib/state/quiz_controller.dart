// Quiz mantığı: soru seçimi, zamanlayıcı, puanlama (ChangeNotifier).
import 'dart:async';
import 'dart:math';
import 'package:flutter/foundation.dart';
import '../data/question_data.dart';

class QuizController extends ChangeNotifier {
  final String userName;

  int currentQuestionIndex = 0;
  int score = 0;
  bool quizCompleted = false;
  String? selectedAnswer;
  bool isAnswerCorrect = false;
  String answerMessage = '';
  final Set<String> answeredQuestions = <String>{};
  bool isQuestionAnswered = false;

  late final List<QuestionData> randomQuestions;

  // (Cevap geçmişi kaldırıldı — final sayfada listeleme yapılmıyor)

  int timeLeft = 10;
  Timer? _timer;

  QuizController({required this.userName}) {
    randomQuestions = _getRandomQuestions();
    _startTimer();
  }

  List<QuestionData> _getRandomQuestions() {
    final random = Random();
    final shuffledList = List<QuestionData>.from(questionData);
    shuffledList.shuffle(random);
    return shuffledList.take(10).toList();
  }

  void _startTimer() {
    timeLeft = 10;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (timeLeft > 0) {
        timeLeft--;
        notifyListeners();
      } else {
        // Süre doldu: cevap verilmemiş sayılır; puan değişmez, doğru cevap gösterilir.
        selectedAnswer = null;
        answerMessage = 'Zaman Bitti! Doğru Cevap: ${randomQuestions[currentQuestionIndex].correctAnswer}';
        isAnswerCorrect = false;
        isQuestionAnswered = true;
        // zaman aşımı: cevap kaydı yapılmıyor (listeleme kaldırıldı)
        _timer?.cancel();
        notifyListeners();
        Future.delayed(const Duration(seconds: 2), () {
          if (currentQuestionIndex < randomQuestions.length - 1) {
            currentQuestionIndex++;
            answerMessage = '';
            isQuestionAnswered = false;
            timeLeft = 10;
            _startTimer();
          } else {
            quizCompleted = true;
          }
          notifyListeners();
        });
      }
    });
  }

  void answerQuestion(String selected) {
    if (isQuestionAnswered) return;

    selectedAnswer = selected;
    isAnswerCorrect = selected == randomQuestions[currentQuestionIndex].correctAnswer;
    if (isAnswerCorrect) {
      score += 100;
      answerMessage = 'Doğru Cevap!';
    } else {
      score -= 50;
      answerMessage = 'Yanlış Cevap! Doğru Cevap: ${randomQuestions[currentQuestionIndex].correctAnswer}';
    }

    answeredQuestions.add(selected);
    // cevap kayıt edilmiyor (final sayfada listeleme kaldırıldı)
    isQuestionAnswered = true;

    _timer?.cancel();
    notifyListeners();

    Future.delayed(const Duration(seconds: 2), () {
      if (currentQuestionIndex < randomQuestions.length - 1) {
        currentQuestionIndex++;
        answerMessage = '';
        isQuestionAnswered = false;
        timeLeft = 10;
        _startTimer();
      } else {
        quizCompleted = true;
      }
      notifyListeners();
    });
  }

  // EndPage tarafından kullanılan özet getter'lar
  // Cevap listeleme özelliği kaldırıldı; özet getter'lar artık yok.

  void restartQuiz() {
    currentQuestionIndex = 0;
    score = 0;
    quizCompleted = false;
    selectedAnswer = null;
    isAnswerCorrect = false;
    answerMessage = '';
    answeredQuestions.clear();
    isQuestionAnswered = false;
    randomQuestions.clear();
    // Soru listesini yeniden oluştur
    randomQuestions.addAll(_getRandomQuestions());
    // geçmiş temizleme: artık kayıt yok
    timeLeft = 10;
    _startTimer();
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}

// Simple private record type to keep per-question result for review.
// Not: _AnswerRecord tipi ve cevap geçmişi kaldırıldı (final sayfada listeleme yok).

