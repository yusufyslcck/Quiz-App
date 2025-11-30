import 'package:flutter/material.dart';

// Bitiş ekranı: oyun bittiğinde kullanıcı adını ve toplam puanı gösterir.
class EndPage extends StatelessWidget {
  final String userName;
  final int score;
  final void Function(BuildContext)? onRestart;

  const EndPage({super.key, required this.userName, required this.score, this.onRestart});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0B2840), Color(0xFF153A4A)],
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(22),
                  constraints: const BoxConstraints(maxWidth: 520),
                  decoration: BoxDecoration(
                    color: const Color.fromRGBO(255, 255, 255, 0.06),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: const Color.fromRGBO(255, 255, 255, 0.08)),
                    boxShadow: [BoxShadow(color: const Color.fromRGBO(0, 0, 0, 0.25), blurRadius: 18, offset: const Offset(0, 10))],
                  ),
                  child: Column(
                    children: [
                      const Icon(Icons.emoji_events, size: 60, color: Color(0xFFFFD27F)),
                      const SizedBox(height: 12),
                      Text('Tebrikler, $userName!', style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800)),
                      const SizedBox(height: 8),
                      Text('Toplam Puan', style: TextStyle(color: Colors.white70, fontSize: 14)),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                        decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(12)),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.star, color: Colors.amber),
                            const SizedBox(width: 8),
                            Text('$score', style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),
                      Text(
                        'Oyun sona erdi.',
                        style: TextStyle(color: Colors.white70),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 18),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFF6D365), foregroundColor: Colors.black87),
                            onPressed: () {
                              if (onRestart != null) {
                                onRestart!(context);
                                return;
                              }
                              // Varsayılan: ilk sayfaya dön (StartPage)
                              Navigator.of(context).popUntil((route) => route.isFirst);
                            },
                            child: const Text('Yeniden Başla'),
                          ),
                          const SizedBox(width: 12),
                          OutlinedButton(
                            style: OutlinedButton.styleFrom(foregroundColor: Colors.white),
                            onPressed: () => Navigator.of(context).popUntil((route) => route.isFirst),
                            child: const Text('Ana Sayfaya Dön'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
