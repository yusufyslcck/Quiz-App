// Yerel soru bankası (yedek): soru, seçenekler ve doğru cevabı içerir.
class QuestionData {
  final String question;
  final List<String> answers;
  final String correctAnswer;

  QuestionData({
    required this.question,
    required this.answers,
    required this.correctAnswer,
  });
}

final List<QuestionData> questionData = [
  QuestionData(
    question: 'Türkiye’nin başkenti neresidir?',
    answers: ['Ankara', 'İstanbul', 'İzmir', 'Bursa'],
    correctAnswer: 'Ankara',
  ),
  QuestionData(
    question: 'En büyük gezegen hangisidir?',
    answers: ['Mars', 'Venüs', 'Jüpiter', 'Satürn'],
    correctAnswer: 'Jüpiter',
  ),
  QuestionData(
    question: 'İstiklal Marşı’nı kim yazmıştır?',
    answers: ['Nazım Hikmet', 'Mehmet Akif Ersoy', 'Orhan Veli', 'Ahmet Haşim'],
    correctAnswer: 'Mehmet Akif Ersoy',
  ),
  QuestionData(
    question: 'Türkiye’de kaç coğrafi bölge vardır?',
    answers: ['5', '6', '7', '8'],
    correctAnswer: '7',
  ),
  QuestionData(
    question: 'Türk bayrağındaki ay ve yıldız ne renktir?',
    answers: ['Beyaz', 'Kırmızı', 'Sarı', 'Yeşil'],
    correctAnswer: 'Beyaz',
  ),
  QuestionData(
    question: 'Deneme türünün kurucusu olarak kabul edilen yazar kimdir?',
    answers: ['Francis Baron', 'Renê Descartes', 'Voltaire', 'Montaigne'],
    correctAnswer: 'Montaigne',
  ),
  // Tekrarlı giriş kaldırıldı; benzersiz sorular kullanılıyor.
  QuestionData(
    question: ' Yer yuvarlağının merkez çekirdeği çevresinde bulunan katı yuvar ve taş küreye ne denir?',
    answers: ['Litosfer', 'Mezosfer', 'Biyosfer', 'Troposfer'],
    correctAnswer: 'Litosfer',
  ),
  QuestionData(
    question: 'İstanbul Boğazı hangi iki denizi birbirine bağlar?',
    answers: ['Karadeniz ve Ege Denizi', 'Karadeniz ve Marmara Denizi', 'Marmara Denizi ve Ege Denizi', 'Akdeniz ve Ege Denizi'],
    correctAnswer: 'Karadeniz ve Marmara Denizi',
  ),
  QuestionData(
    question: 'Hangisi bir Nobel Ödülü kazanan Türk bilim insanıdır?',
    answers: ['Cevdet Sunay', 'Orhan Pamuk', 'Aziz Sancar', 'Süleyman Demirel'],
    correctAnswer: 'Aziz Sancar',
  ),
  QuestionData(
    question: 'Bir yıl kaç gündür?',
    answers: ['360', '365', '366', '364'],
    correctAnswer: '365',
  ),
  QuestionData(
    question: 'Hangisi Albert Einstein’ın geliştirdiği ünlü teoriyle ilgilidir?',
    answers: ['Kuantum mekaniği', 'Görelilik teorisi', 'Karadelik teorisi', 'İdeal gaz yasası'],
    correctAnswer: 'Görelilik teorisi',
  ),
  QuestionData(
    question: 'Atom numarası 92 olan element nedir?',
    answers: ['Uranyum', 'Neptünyum', 'Plütonyum', 'Thorium'],
    correctAnswer: 'Uranyum',
  ),
  QuestionData(
    question: 'İstanbul’un fethinde kullanılan büyük kuşatma toplarını tasarlayan mühendis kimdir?',
    answers: ['Mimar Sinan', 'Leonardo da Vinci', 'Urban', 'Piri Reis'],
    correctAnswer: 'Urban',
  ),
  QuestionData(
    question: 'Hangi element suyun bileşiğidir?',
    answers: ['Hidrojen', 'Kömür', 'Alüminyum', 'Azot'],
    correctAnswer: 'Hidrojen',
  ),
  QuestionData(
    question: 'En hızlı kara hayvanı hangisidir?',
    answers: ['Aslan', 'Zebra', 'Çita', 'Fil'],
    correctAnswer: 'Çita',
  ),
  QuestionData(
    question: 'Bir yılın ortalama sıcaklıkları ve hava olaylarını incelediğimiz bilim dalı nedir?',
    answers: ['Meteoroloji', 'Astroloji', 'Jeoloji', 'Fizik'],
    correctAnswer: 'Meteoroloji',
  ),
  QuestionData(
    question: 'Hangi elementin sembolü "O" ile gösterilir?',
    answers: ['Altın', 'Oksijen', 'Su', 'Karbon'],
    correctAnswer: 'Oksijen',
  ),
  QuestionData(
    question: 'Hangi gezegen güneşe en yakın olandır?',
    answers: ['Venüs', 'Dünya', 'Merkür', 'Satürn'],
    correctAnswer: 'Merkür',
  ),
  QuestionData(
    question: 'Aşağıdaki hangi ünlü yazar "Suç ve Ceza" adlı romanın yazarıdır?',
    answers: ['Tolstoy', 'Dostoyevski', 'Hemingway', 'Shakespeare'],
    correctAnswer: 'Dostoyevski',
  ),
  QuestionData(
    question: 'Bir eşkenar üçgenin tüm açıları kaçar derecedir?',
    answers: ['30 derece', '45 derece', '60 derece', '90 derece'],
    correctAnswer: '60 derece',
  ),
  QuestionData(
    question: 'Dünya üzerindeki en büyük okyanus hangisidir?',
    answers: ['Atlas Okyanusu', 'Hint Okyanusu', 'Pasifik Okyanusu', 'Arktik Okyanusu'],
    correctAnswer: 'Pasifik Okyanusu',
  ),
  QuestionData(
    question: 'Hangi futbol takımı, en fazla Şampiyonlar Ligi şampiyonluğu kazanmıştır?',
    answers: ['Real Madrid', 'Barcelona', 'Bayern Münih', 'Liverpool'],
    correctAnswer: 'Real Madrid',
  ),
  QuestionData(
    question: 'Roger Federer hangi spor dalında ünlüdür?',
    answers: ['Basketbol', 'Futbol', 'Tenis', 'Golf'],
    correctAnswer: 'Tenis',
  ),
  QuestionData(
    question: '“Gülü seven dikenine katlanır” deyimi ne anlama gelir?',
    answers: ['Her güzel şeyin zorlukları vardır', 'Gül kokusunu sevenlere diken verir', 'Zorluklar gül gibi geçer', 'Dikenlerden kaçmak gerekir'],
    correctAnswer: 'Her güzel şeyin zorlukları vardır',
  ),
  QuestionData(
    question: 'Futbolun dünya şampiyonasını düzenleyen organizasyonun adı nedir?',
    answers: ['UEFA', 'FIFA', 'IOC', 'CIFA'],
    correctAnswer: 'FIFA',
  ),
  QuestionData(
    question: 'Hangi gezegen “Kızıl Gezegen” olarak bilinir?',
    answers: ['Venüs', 'Mars', 'Uranüs', 'Satürn'],
    correctAnswer: 'Mars',
  ),
  QuestionData(
    question: 'Su hangi sıcaklıkta donmaya başlar?',
    answers: ['0°C', '5°C', '10°C', '15°C'],
    correctAnswer: '0°C',
  ),
  QuestionData(
    question: 'Hangi kelimenin yazımı yanlıştır?',
    answers: ['Döküman', 'İş birliği', 'Herkes', 'Altyapı'],
    correctAnswer: 'Döküman',
  ),
  QuestionData(
    question: 'İlk Türk devletinin adı nedir?',
    answers: ['Selçuklu Devleti', 'Osmanlı İmparatorluğu', 'Göktürkler', 'Karakhanlılar'],
    correctAnswer: 'Göktürkler',
  ),
  QuestionData(
    question: '“The Godfather” filminde başrol oyuncusu kimdir?',
    answers: ['Al Pacino', 'Robert De Niro', 'Marlon Brando', 'Jack Nicholson'],
    correctAnswer: 'Marlon Brando',
  ),
  QuestionData(
    question: 'Hangisi James Bond filmidir?',
    answers: ['Skyfall', 'Inception', 'Avatar', 'The Dark Knight'],
    correctAnswer: 'Skyfall',
  ),
  QuestionData(
    question: 'Türkiye’nin en uzun nehri hangisidir?',
    answers: ['Fırat Nehri', 'Kızılırmak', 'Dicle Nehri', 'Menderes Nehri'],
    correctAnswer: 'Kızılırmak',
  ),
  QuestionData(
    question: 'Istanbul hangi iki kıtayı birbirine bağlar?',
    answers: ['Avrupa ve Asya', 'Afrika ve Avrupa', 'Avrupa ve Antarktika', 'Asya ve Afrika'],
    correctAnswer: 'Avrupa ve Asya',
  ),
  QuestionData(
    question: 'Hangi müzik aleti, genellikle yaylı çalgılar ailesine aittir?',
    answers: ['Piyano', 'Gitar', 'Keman', 'Saksafon'],
    correctAnswer: 'Keman',
  ),
  QuestionData(
    question: '"Öğrenmek, insanın doğasında vardır." sözü kime aittir?',
    answers: ['Sokrates', 'Aristoteles', 'Konfüçyüs', 'Friedrich Nietzsche'],
    correctAnswer: 'Sokrates',
  ),
  QuestionData(
    question: 'Hangi elementin sembolü Fe’dir?',
    answers: ['Altın', 'Bakır', 'Demir', 'Gümüş'],
    correctAnswer: 'Demir',
  ),
  QuestionData(
    question: 'Çin Seddi ne kadar uzunluktadır?',
    answers: ['10.000 km', '13.170 km', '15.000 km', '20.000 km'],
    correctAnswer: '13.170 km',
  ),
  QuestionData(
    question: '“İnsan Ne İle Yaşar?” adlı eserin yazarı kimdir?',
    answers: ['Tolstoy', 'Dostoyevski', 'Gogol', 'Çehov'],
    correctAnswer: 'Tolstoy',
  ),
  QuestionData(
    question: '“Melankoli” kelimesi ne anlama gelir?',
    answers: ['Neşe', 'Keder', 'Huzur', 'Şevk'],
    correctAnswer: 'Keder',
  ),
];
