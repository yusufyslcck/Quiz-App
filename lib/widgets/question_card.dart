import 'package:flutter/material.dart';

// Soru kartı: soru metnini gösteren görsel UI bileşeni.
class QuestionCard extends StatelessWidget {
  final String question;

  const QuestionCard({super.key, required this.question});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOutExpo,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color.fromRGBO(255, 255, 255, 0.06),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white10),
        boxShadow: [
          BoxShadow(
            color: const Color.fromRGBO(0, 0, 0, 0.18),
            blurRadius: 14,
            offset: const Offset(0, 10),
          ),
        ],
        gradient: const LinearGradient(
          colors: [Color.fromRGBO(255, 255, 255, 0.02), Color.fromRGBO(255, 255, 255, 0.06)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Text(
        question,
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Colors.white),
        textAlign: TextAlign.center,
      ),
    );
  }
}
