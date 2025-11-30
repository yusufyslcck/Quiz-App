# Quiz Master

Basit, şık bir Flutter quiz uygulaması — web ve mobil için hazırlanmıştır. Bu repo, soruları yerel bir veri kaynağından okuyup 10 soruluk bir sınav sunar, zamanlayıcı, puanlama ve bitiş ekranı içerir.

Özellikler
- Başlangıç ekranı: kullanıcı adı alır, puanlama kurallarını gösterir.
- Quiz ekranı: 10 soruluk rastgele seçilen soru seti, her soru için zamanlayıcı.
- Puanlama: Doğru +100, Yanlış -50, Süre dolunca 0 (cevap verilmemiş sayılır).
- Cevapların reveal görünümleri (doğru/yanlış/zaman aşımı), pulsing soru göstergesi.
- Bitiş ekranı: kullanıcı adı + toplam puan, "Yeniden Başla" ve "Ana Sayfaya Dön".
- Basit cevap inceleme desteği (yanlış/boş cevapların listesi).

Hızlı Başlangıç (Windows / PowerShell)
1. Gereksinimler

- Flutter SDK kurulu 
- Chrome yüklüyse web hedefinde çalıştırabilirsiniz.

2. Bağımlılıkları yükle

```powershell
flutter pub get
```

3. Uygulamayı Chrome'da çalıştır

```powershell
flutter run -d chrome
```

4. Testler

```powershell
flutter test
```

5. Statik analiz

```powershell
flutter analyze
```

Dosya/klasör notları
- `lib/main.dart` — Uygulama kökünü, `StartPage` ve `QuizHomePage` görüntülerini içerir.
- `lib/state/quiz_controller.dart` — Quiz mantığı: soru seçimi, zamanlayıcı, puanlama, cevap geçmişi (ChangeNotifier).
- `lib/data/question_data.dart` — Yerel soru bankası. Yeni soru eklemek veya düzenlemek için burayı kullanın.
- `lib/widgets/question_card.dart` — Soru gösterim bileşeni (UI).
- `lib/widgets/answer_button.dart` — Cevap butonları; selected/reveal stillerini yönetir.
- `lib/widgets/end_page.dart` — Bitiş ekranı; kullanıcı ve skor gösterimi.

Puanlama ve davranış
- Doğru cevap: +100 puan
- Yanlış cevap: -50 puan
- Süre doldu (cevap verilmedi): 0 puan (cezalandırma yok), doğru cevap gösterilir ve kayda alınır.

Nasıl soruları düzenlerim?
- `lib/data/question_data.dart` içindeki `questionData` listesini düzenleyin. Her madde `QuestionData(question, answers, correctAnswer)` formatındadır.

 Eklenebilecekler (öncelikli 2 öneri)
 - Uzak API'den soru çekme: Soruları bir REST API veya Firebase'den almak. Uç nokta erişilemezse yerel `question_data.dart` yedeği kullanılmalı.
 - Liderboard / Sıralama: Sunucu tarafı veya `shared_preferences` ile oyuncu skorlarını saklayıp StartPage ve EndPage'de gösterme.


# quiz_app
