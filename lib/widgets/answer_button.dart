import 'package:flutter/material.dart';

// Cevap butonu: UI, seçim ve reveal (doğru/yanlış/zaman aşımı) görünümlerini yönetir.
class AnswerButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool selected;
  final bool correct;
  final bool reveal;
  final bool revealTimeout;

  const AnswerButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.selected = false,
    this.correct = false,
    this.reveal = false,
    this.revealTimeout = false,
  });

  Color _backgroundColor(BuildContext context) {
    if (reveal) {
      if (revealTimeout) {
        if (correct) return const Color(0xFFFFD54F);
        return const Color.fromRGBO(255, 255, 255, 0.04);
      }

      if (correct) return const Color(0xFF2ECC71);
      if (selected) return const Color(0xFFE57373);
      return const Color.fromRGBO(255, 255, 255, 0.04);
    }

    if (!selected) return const Color.fromRGBO(255, 255, 255, 0.06);
    return correct ? const Color(0xFF2ECC71) : const Color(0xFF42A5F5);
  }

  Color _textColor(BuildContext context) {
    if (reveal) {
      if (revealTimeout) {
        if (correct) return Colors.black87;
        return Colors.white70;
      }

      if (correct) return Colors.white;
      if (selected) return Colors.white;
      return Colors.white70;
    }

    if (!selected) return Colors.white70;
    return Colors.white;
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
      decoration: BoxDecoration(
        color: _backgroundColor(context),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: selected ? const Color(0xFF4FC3F7) : Colors.white10, width: selected ? 2 : 1),
        boxShadow: [
          if (selected)
            BoxShadow(
              color: const Color.fromRGBO(79, 195, 247, 0.28),
              blurRadius: 14,
              spreadRadius: 1,
              offset: const Offset(0, 6),
            ),
          BoxShadow(
            color: const Color.fromRGBO(0, 0, 0, 0.06),
            blurRadius: 6,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
          child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onPressed,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 14.0, horizontal: 20.0),
                child: Center(
                  child: Text(
                    text,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: _textColor(context),
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              // Sonuç göstergesi: doğru ise tik, yanlış seçili ise çarpı göster
              if (reveal && (correct || selected))
                Positioned(
                  right: -8,
                  top: -8,
                  child: Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      color: revealTimeout
                          ? (correct ? const Color(0xFFFFD54F) : const Color(0xFFE57373))
                          : (correct ? const Color(0xFF2ECC71) : const Color(0xFFE57373)),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                      boxShadow: [
                        BoxShadow(color: const Color.fromRGBO(0, 0, 0, 0.18), blurRadius: 6, offset: const Offset(0, 3)),
                      ],
                    ),
                    child: Icon(
                      correct ? Icons.check : Icons.close,
                      size: 16,
                      color: revealTimeout && correct ? Colors.black87 : Colors.white,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
