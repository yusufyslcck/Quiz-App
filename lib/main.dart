// Uygulama giriş noktası — `QuizApp`, `StartPage` ve `QuizHomePage` içerir.
import 'dart:ui';
import 'package:flutter/material.dart';
import 'state/quiz_controller.dart';
import 'widgets/question_card.dart';
import 'widgets/answer_button.dart';
import 'widgets/end_page.dart';

void main() {
  runApp(const QuizApp());
}

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'QUIZ UYGULAMASI',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.transparent,
        textTheme: const TextTheme(
          bodyMedium: TextStyle(fontSize: 16),
        ),
      ),
      home: const StartPage(),
    );
  }
}

class StartPage extends StatefulWidget {
  const StartPage({super.key});

  @override
  State<StartPage> createState() => _StartPageState();
}

class _StartPageState extends State<StartPage> {
  final TextEditingController _nameController = TextEditingController();
  String _errorMessage = '';

  void _showScoringInfo() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.grey[900],
        title: const Text('Puanlama Kuralları', style: TextStyle(color: Colors.white)),
        content: const Text(
            'Her doğru cevap +100 puan kazandırır. Her yanlış cevap -50 puan kaybettirir. Zaman dolarsa cevap verilmemiş sayılır ve 0 puan uygulanır.',
            style: TextStyle(color: Colors.white70)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Kapat'),
          ),
        ],
      ),
    );
  }

  void _startQuiz() {
    setState(() {
      if (_nameController.text.isEmpty) {
        _errorMessage = 'Lütfen adınızı girin.';
      } else if (RegExp(r'^[0-9]+$').hasMatch(_nameController.text)) {
        _errorMessage = 'Kullanıcı adı sadece harflerden oluşmalıdır.';
      } else {
        _errorMessage = '';
        String userName = _nameController.text[0].toUpperCase() + _nameController.text.substring(1);
        final controller = QuizController(userName: userName);
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => QuizHomePage(controller: controller),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0B2840), Color(0xFF153A4A), Color(0xFF214B59)],
          ),
        ),
        child: Center(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Container(
                width: MediaQuery.of(context).size.width * 0.86,
                constraints: const BoxConstraints(maxWidth: 520),
                padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 30),
                decoration: BoxDecoration(
                  color: const Color.fromRGBO(255, 255, 255, 0.06),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color.fromRGBO(255, 255, 255, 0.08)),
                  boxShadow: [
                    BoxShadow(color: const Color.fromRGBO(0, 0, 0, 0.25), blurRadius: 20, offset: const Offset(0, 10)),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.psychology, size: 56, color: Colors.white70),
                    const SizedBox(height: 8),
                    ShaderMask(
                      shaderCallback: (bounds) => const LinearGradient(
                        colors: [Color(0xFFFFD27F), Color(0xFFC28F2A)],
                      ).createShader(Rect.fromLTWH(0, 0, bounds.width, bounds.height)),
                      blendMode: BlendMode.srcIn,
                      child: const Text(
                        'QUIZ MASTER',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 34, fontWeight: FontWeight.w900, letterSpacing: 1.2),
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Bilgini Test Et, Zirveye Oyna!',
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      alignment: WrapAlignment.center,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 10,
                      children: [
                        ConstrainedBox(
                          constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.62, minWidth: 0),
                          child: GestureDetector(
                            onTap: () => _showScoringInfo(),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                              decoration: BoxDecoration(
                                color: Colors.white12,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(color: Colors.white24),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: const [
                                  Icon(Icons.info_outline, color: Colors.white70, size: 16),
                                  SizedBox(width: 8),
                                  Flexible(child: Text('Her doğru +100, yanlış -50; süre dolarsa 0 puan', style: TextStyle(color: Colors.white70))),
                                ],
                              ),
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: () => _showScoringInfo(),
                          icon: const Icon(Icons.help_outline, color: Colors.white70),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text('Adınızı Girin ve Maceraya Başlayın:', style: TextStyle(color: Colors.white70)),
                    ),
                    const SizedBox(height: 10),
                    
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          BoxShadow(color: Colors.blueAccent.withAlpha(46), blurRadius: 18, spreadRadius: 1),
                        ],
                      ),
                      child: TextField(
                        controller: _nameController,
                        style: const TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          hintText: 'Oyuncu Adı',
                          hintStyle: TextStyle(color: const Color.fromRGBO(255, 255, 255, 0.63)),
                          filled: true,
                          fillColor: const Color.fromRGBO(255, 255, 255, 0.03),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide.none),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    if (_errorMessage.isNotEmpty)
                      Text(_errorMessage, style: const TextStyle(color: Colors.redAccent)),
                    const SizedBox(height: 8),
                    SizedBox(
                      width: 220,
                      child: GestureDetector(
                        onTap: _startQuiz,
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 18),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(colors: [Color(0xFFF6D365), Color(0xFFC47C2C)]),
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: [BoxShadow(color: const Color.fromRGBO(0, 0, 0, 0.25), blurRadius: 12, offset: const Offset(0, 8))],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
                              Text('BAŞLA', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold, fontSize: 16)),
                              SizedBox(width: 8),
                              Icon(Icons.arrow_forward, color: Colors.black87),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class QuizHomePage extends StatefulWidget {
  final QuizController controller;

  const QuizHomePage({required this.controller, super.key});

  @override
  State<QuizHomePage> createState() => _QuizHomePageState();
}

class _QuizHomePageState extends State<QuizHomePage> with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnim;
  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onControllerChanged);
    _pulseController = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
    _pulseAnim = Tween<double>(begin: 1.0, end: 1.04).animate(CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut));
    _pulseController.repeat(reverse: true);
  }

  void _onControllerChanged() {
    if (!mounted) return;
    setState(() {});
    final c = widget.controller;
    if (c.quizCompleted) {
      // Çoklu yönlendirmeyi engelle
      if (!_navigatedToEnd) {
        _navigatedToEnd = true;
        Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (ctx) => EndPage(
              userName: c.userName,
              score: c.score,
              onRestart: (restartCtx) {
                Navigator.of(restartCtx).pushReplacement(MaterialPageRoute(builder: (_) => QuizHomePage(controller: QuizController(userName: c.userName))));
              },
            )));
      }
    }
  }

  bool _navigatedToEnd = false;

  @override
  void dispose() {
    widget.controller.removeListener(_onControllerChanged);
    _pulseController.stop();
    _pulseController.dispose();
    widget.controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF141E30), Color(0xFF243B55)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Hoşgeldiniz, ${c.userName}!', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white)),
                    Expanded(
                      child: Center(
                        child: ShaderMask(
                          shaderCallback: (bounds) => const LinearGradient(colors: [Color(0xFFFFD27F), Color(0xFFC28F2A)]).createShader(Rect.fromLTWH(0, 0, bounds.width, bounds.height)),
                          blendMode: BlendMode.srcIn,
                          child: const Text('QUIZ MASTER', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, letterSpacing: 1.2)),
                        ),
                      ),
                    ),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 400),
                      transitionBuilder: (child, anim) => ScaleTransition(scale: anim, child: child),
                      child: Container(
                        key: ValueKey<int>(c.score),
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(12)),
                        child: Row(
                          children: [
                            const Icon(Icons.star, color: Colors.amber),
                            const SizedBox(width: 8),
                            Text('${c.score} Puan', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),
                
                Center(
                  child: Container(
                    width: double.infinity,
                    constraints: const BoxConstraints(maxWidth: 520),
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white12,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: Colors.white10),
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Align(
                          alignment: Alignment.centerLeft,
                          child: FractionallySizedBox(
                            widthFactor: (c.timeLeft / 10),
                            child: Container(
                              height: 14,
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(colors: [Color(0xFF7FDBFF), Color(0xFF42A5F5)]),
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: [BoxShadow(color: const Color.fromRGBO(66,165,245,0.28), blurRadius: 12, offset: const Offset(0, 6))],
                              ),
                            ),
                          ),
                        ),
                        
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 18),
                QuestionCard(question: '"${c.randomQuestions[c.currentQuestionIndex].question}"'),
                const SizedBox(height: 18),

                // Cevap butonları
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 520),
                  child: GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 2.6,
                    physics: const NeverScrollableScrollPhysics(),
                    children: c.randomQuestions[c.currentQuestionIndex].answers.map((answer) {
                      final isSelected = c.selectedAnswer == answer;
                      final isCorrectOption = answer == c.randomQuestions[c.currentQuestionIndex].correctAnswer;
                      final reveal = c.isQuestionAnswered;
                      final revealTimeout = c.isQuestionAnswered && c.selectedAnswer == null;
                      return AnswerButton(
                        text: answer,
                        selected: isSelected,
                        correct: isCorrectOption,
                        reveal: reveal,
                        revealTimeout: revealTimeout,
                        onPressed: () => c.answerQuestion(answer),
                      );
                    }).toList(),
                  ),
                ),

                const SizedBox(height: 12),
                if (c.answerMessage.isNotEmpty)
                  Text(
                    c.answerMessage,
                    style: TextStyle(
                      color: (c.isQuestionAnswered && c.selectedAnswer == null)
                          ? const Color(0xFFFFD54F)
                          : (c.isAnswerCorrect ? Colors.greenAccent : Colors.redAccent),
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                  ),

                // Cevapların altında gösterilen soru sayacı (progress bardan taşındı)
                const SizedBox(height: 12),
                Center(
                  child: ScaleTransition(
                    scale: _pulseAnim,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white10,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(color: const Color.fromRGBO(0, 0, 0, 0.08), blurRadius: 8, offset: const Offset(0, 4)),
                        ],
                      ),
                      child: Text('Soru ${c.currentQuestionIndex + 1}/${c.randomQuestions.length}', style: const TextStyle(color: Colors.white70, fontWeight: FontWeight.w600)),
                    ),
                  ),
                ),

                const Spacer(),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
