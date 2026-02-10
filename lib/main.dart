import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const YKSQuestApp());
}

class YKSQuestApp extends StatelessWidget {
  const YKSQuestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'YKS Quest 🎯',
      theme: ThemeData(useMaterial3: true, brightness: Brightness.light),
      home: const HomeScreen(),
    );
  }
}

// ═══════════════════════════════════════════
// Data
// ═══════════════════════════════════════════

enum Subject { matematik, turkce, fen, sosyal }

extension SubjectExt on Subject {
  String get label {
    switch (this) {
      case Subject.matematik: return 'Matematik';
      case Subject.turkce: return 'Türkçe';
      case Subject.fen: return 'Fen Bilimleri';
      case Subject.sosyal: return 'Sosyal Bilimler';
    }
  }

  String get emoji {
    switch (this) {
      case Subject.matematik: return '📐';
      case Subject.turkce: return '📖';
      case Subject.fen: return '🔬';
      case Subject.sosyal: return '🌍';
    }
  }

  Color get color {
    switch (this) {
      case Subject.matematik: return const Color(0xFF6C63FF);
      case Subject.turkce: return const Color(0xFFFF6584);
      case Subject.fen: return const Color(0xFF43A047);
      case Subject.sosyal: return const Color(0xFFFF8F00);
    }
  }

  List<Color> get gradient {
    switch (this) {
      case Subject.matematik: return [const Color(0xFF6C63FF), const Color(0xFF3F51B5)];
      case Subject.turkce: return [const Color(0xFFFF6584), const Color(0xFFE91E63)];
      case Subject.fen: return [const Color(0xFF66BB6A), const Color(0xFF2E7D32)];
      case Subject.sosyal: return [const Color(0xFFFFB74D), const Color(0xFFE65100)];
    }
  }
}

class Question {
  final Subject subject;
  final String text;
  final List<String> options;
  final int correctIndex;
  final String explanation;
  final int difficulty; // 1-3

  const Question({
    required this.subject,
    required this.text,
    required this.options,
    required this.correctIndex,
    required this.explanation,
    this.difficulty = 1,
  });
}

const List<Question> questionBank = [
  // ── MATEMATİK ──
  Question(
    subject: Subject.matematik,
    text: '2x - 6 = 10 denkleminde x kaçtır?',
    options: ['4', '6', '8', '10'],
    correctIndex: 2,
    explanation: '2x = 16 → x = 8',
    difficulty: 1,
  ),
  Question(
    subject: Subject.matematik,
    text: 'Bir üçgenin iç açıları toplamı kaç derecedir?',
    options: ['90°', '180°', '270°', '360°'],
    correctIndex: 1,
    explanation: 'Her üçgenin iç açıları toplamı 180° dir.',
    difficulty: 1,
  ),
  Question(
    subject: Subject.matematik,
    text: '3! (3 faktöriyel) kaçtır?',
    options: ['3', '6', '9', '12'],
    correctIndex: 1,
    explanation: '3! = 3 × 2 × 1 = 6',
    difficulty: 1,
  ),
  Question(
    subject: Subject.matematik,
    text: 'log₁₀(1000) kaçtır?',
    options: ['2', '3', '4', '10'],
    correctIndex: 1,
    explanation: '10³ = 1000 olduğundan log₁₀(1000) = 3',
    difficulty: 2,
  ),
  Question(
    subject: Subject.matematik,
    text: 'x² - 9 = 0 denkleminin kökleri nelerdir?',
    options: ['±1', '±3', '±9', '±27'],
    correctIndex: 1,
    explanation: 'x² = 9 → x = ±3',
    difficulty: 2,
  ),
  Question(
    subject: Subject.matematik,
    text: 'Bir çemberin çevresi 2πr ise, alanı nedir?',
    options: ['πr', 'πr²', '2πr²', 'πd'],
    correctIndex: 1,
    explanation: 'Çemberin alanı πr² formülüyle hesaplanır.',
    difficulty: 1,
  ),
  Question(
    subject: Subject.matematik,
    text: '√144 kaçtır?',
    options: ['10', '11', '12', '14'],
    correctIndex: 2,
    explanation: '12 × 12 = 144, yani √144 = 12',
    difficulty: 1,
  ),
  Question(
    subject: Subject.matematik,
    text: 'Ardışık iki çift sayının toplamı 26 ise küçük olan sayı kaçtır?',
    options: ['10', '12', '14', '16'],
    correctIndex: 1,
    explanation: 'n + (n+2) = 26 → 2n = 24 → n = 12',
    difficulty: 2,
  ),

  // ── TÜRKÇE ──
  Question(
    subject: Subject.turkce,
    text: '"Ameliyat" kelimesindeki ses olayı hangisidir?',
    options: ['Ünsüz yumuşaması', 'Ünlü düşmesi', 'Ünsüz benzeşmesi', 'Kaynaşma'],
    correctIndex: 1,
    explanation: 'Ameliyat < ameliye + at → ünlü düşmesi',
    difficulty: 2,
  ),
  Question(
    subject: Subject.turkce,
    text: '"Ali kitabı okudu." cümlesinde nesne hangisidir?',
    options: ['Ali', 'kitabı', 'okudu', 'cümlenin tamamı'],
    correctIndex: 1,
    explanation: '"Kitabı" belirtili nesne görevindedir (neyi okudu?).',
    difficulty: 1,
  ),
  Question(
    subject: Subject.turkce,
    text: 'Aşağıdakilerden hangisi bir bağlaçtır?',
    options: ['güzel', 'fakat', 'hızlıca', 'ev'],
    correctIndex: 1,
    explanation: '"Fakat" cümleleri veya öğeleri birbirine bağlayan bir bağlaçtır.',
    difficulty: 1,
  ),
  Question(
    subject: Subject.turkce,
    text: '"Göz" kelimesinin mecaz anlamı hangi cümlede kullanılmıştır?',
    options: [
      'Gözleri çok güzeldi.',
      'Masanın gözünü açtı.',
      'Gözüne toz kaçtı.',
      'Gözlerini kapadı.',
    ],
    correctIndex: 1,
    explanation: '"Masanın gözü" ifadesinde göz, çekmece anlamında mecaz kullanılmıştır.',
    difficulty: 2,
  ),
  Question(
    subject: Subject.turkce,
    text: 'Hangisi yapım ekidir?',
    options: ['-ler', '-de', '-lık', '-ın'],
    correctIndex: 2,
    explanation: '"-lık" isimden isim yapan bir yapım ekidir (örn: göz-lük).',
    difficulty: 2,
  ),
  Question(
    subject: Subject.turkce,
    text: '"Ev-ler-imiz-den" kelimesinde kaç ek vardır?',
    options: ['2', '3', '4', '5'],
    correctIndex: 1,
    explanation: 'ev + ler + imiz + den = kök + 3 ek',
    difficulty: 1,
  ),

  // ── FEN BİLİMLERİ ──
  Question(
    subject: Subject.fen,
    text: 'Suyun kimyasal formülü nedir?',
    options: ['H₂O', 'CO₂', 'NaCl', 'O₂'],
    correctIndex: 0,
    explanation: 'Su, 2 hidrojen ve 1 oksijen atomundan oluşur: H₂O',
    difficulty: 1,
  ),
  Question(
    subject: Subject.fen,
    text: 'Periyodik tabloda altın (Au) kaçıncı grupta yer alır?',
    options: ['1B (11)', '8B', '2A', '7A'],
    correctIndex: 0,
    explanation: 'Altın (Au) periyodik tablonun 11. grubunda (1B) yer alır.',
    difficulty: 2,
  ),
  Question(
    subject: Subject.fen,
    text: 'DNA\'nın açılımı nedir?',
    options: [
      'Deoksiribonükleik asit',
      'Diribonükleik asit',
      'Deoksiriboz asit',
      'Diaminonükleik asit',
    ],
    correctIndex: 0,
    explanation: 'DNA = Deoksiribonükleik Asit. Genetik bilgiyi taşıyan moleküldür.',
    difficulty: 1,
  ),
  Question(
    subject: Subject.fen,
    text: 'Newton\'un 2. hareket yasası hangisidir?',
    options: ['F = ma', 'E = mc²', 'F = G(m₁m₂/r²)', 'P = F/A'],
    correctIndex: 0,
    explanation: 'Kuvvet = kütle × ivme (F = ma)',
    difficulty: 1,
  ),
  Question(
    subject: Subject.fen,
    text: 'İnsan vücudunda en büyük organ hangisidir?',
    options: ['Karaciğer', 'Beyin', 'Deri', 'Akciğer'],
    correctIndex: 2,
    explanation: 'Deri, yaklaşık 2 m² yüzey alanıyla vücudun en büyük organıdır.',
    difficulty: 1,
  ),
  Question(
    subject: Subject.fen,
    text: 'Fotosentez sırasında bitki ne üretir?',
    options: ['CO₂ ve su', 'O₂ ve glikoz', 'N₂ ve protein', 'H₂ ve enerji'],
    correctIndex: 1,
    explanation: '6CO₂ + 6H₂O → C₆H₁₂O₆ + 6O₂ (Işık enerjisi ile)',
    difficulty: 2,
  ),

  // ── SOSYAL BİLİMLER ──
  Question(
    subject: Subject.sosyal,
    text: 'Türkiye Cumhuriyeti hangi yıl ilan edilmiştir?',
    options: ['1919', '1920', '1922', '1923'],
    correctIndex: 3,
    explanation: 'Cumhuriyet 29 Ekim 1923\'te ilan edilmiştir.',
    difficulty: 1,
  ),
  Question(
    subject: Subject.sosyal,
    text: 'Anadolu\'da kurulan ilk Türk beyliği hangisidir?',
    options: ['Osmanlılar', 'Danişmentliler', 'Saltuklar', 'Artuklular'],
    correctIndex: 2,
    explanation: 'Saltuklular (1071) Anadolu\'da kurulan ilk Türk beyliğidir.',
    difficulty: 2,
  ),
  Question(
    subject: Subject.sosyal,
    text: 'Türkiye\'nin en uzun nehri hangisidir?',
    options: ['Fırat', 'Kızılırmak', 'Sakarya', 'Dicle'],
    correctIndex: 1,
    explanation: 'Kızılırmak, 1355 km ile Türkiye\'nin en uzun nehridir.',
    difficulty: 1,
  ),
  Question(
    subject: Subject.sosyal,
    text: 'Kurtuluş Savaşı\'nın ilk askeri zaferi hangisidir?',
    options: ['Sakarya', 'Dumlupınar', 'I. İnönü', 'Çanakkale'],
    correctIndex: 2,
    explanation: 'I. İnönü Muharebesi (6-10 Ocak 1921) Kurtuluş Savaşı\'nın ilk askeri zaferidir.',
    difficulty: 2,
  ),
  Question(
    subject: Subject.sosyal,
    text: 'Hangisi Atatürk ilkelerinden biri DEĞİLDİR?',
    options: ['Cumhuriyetçilik', 'Milliyetçilik', 'Monarşi', 'Laiklik'],
    correctIndex: 2,
    explanation: 'Monarşi bir Atatürk ilkesi değildir. 6 temel ilke: Cumhuriyetçilik, Milliyetçilik, Halkçılık, Devletçilik, Laiklik, İnkılâpçılık.',
    difficulty: 1,
  ),
  Question(
    subject: Subject.sosyal,
    text: 'Türkiye\'nin kaç coğrafi bölgesi vardır?',
    options: ['5', '6', '7', '8'],
    correctIndex: 2,
    explanation: 'Türkiye 7 coğrafi bölgeye ayrılmıştır.',
    difficulty: 1,
  ),
];

// ═══════════════════════════════════════════
// Game State (in-memory)
// ═══════════════════════════════════════════

class GameState {
  static int totalXP = 0;
  static int streak = 0;
  static int bestStreak = 0;
  static int totalCorrect = 0;
  static int totalAnswered = 0;

  static int get level => (totalXP ~/ 100) + 1;
  static double get levelProgress => (totalXP % 100) / 100.0;

  static String get rank {
    if (level >= 20) return '🏆 YKS Ustası';
    if (level >= 15) return '🌟 Derece Adayı';
    if (level >= 10) return '🔥 Soru Canavarı';
    if (level >= 5) return '📚 Çalışkan Öğrenci';
    return '🌱 Yeni Başlayan';
  }

  static void addCorrect(int difficulty) {
    totalCorrect++;
    totalAnswered++;
    streak++;
    if (streak > bestStreak) bestStreak = streak;
    int xp = 10 * difficulty;
    if (streak >= 3) xp += 5; // Streak bonus
    if (streak >= 5) xp += 10;
    if (streak >= 10) xp += 20;
    totalXP += xp;
  }

  static void addWrong() {
    totalAnswered++;
    streak = 0;
  }
}

// ═══════════════════════════════════════════
// Home Screen
// ═══════════════════════════════════════════

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  void _openSubject(Subject subject) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => QuizScreen(subject: subject)),
    ).then((_) => setState(() {})); // Refresh stats on return
  }

  void _openMixed() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const QuizScreen(subject: null)),
    ).then((_) => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF667eea), Color(0xFF764ba2)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Header ──
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'YKS Quest 🎯',
                            style: GoogleFonts.poppins(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            GameState.rank,
                            style: GoogleFonts.nunito(
                              fontSize: 16,
                              color: Colors.white70,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Level badge
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withValues(alpha: 0.2),
                        border: Border.all(color: Colors.amberAccent, width: 3),
                      ),
                      child: Center(
                        child: Text(
                          'Lv${GameState.level}',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.amberAccent,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                // XP Bar
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: GameState.levelProgress,
                    minHeight: 8,
                    backgroundColor: Colors.white.withValues(alpha: 0.2),
                    valueColor: const AlwaysStoppedAnimation(Colors.amberAccent),
                  ),
                ),
                Text(
                  '${GameState.totalXP % 100}/100 XP',
                  style: GoogleFonts.nunito(fontSize: 12, color: Colors.white60),
                ),

                const SizedBox(height: 24),

                // ── Stats Row ──
                Row(
                  children: [
                    _MiniStatCard(
                      emoji: '🔥',
                      value: '${GameState.streak}',
                      label: 'Streak',
                      color: Colors.orangeAccent,
                    ),
                    const SizedBox(width: 10),
                    _MiniStatCard(
                      emoji: '⭐',
                      value: '${GameState.bestStreak}',
                      label: 'En İyi',
                      color: Colors.amberAccent,
                    ),
                    const SizedBox(width: 10),
                    _MiniStatCard(
                      emoji: '✅',
                      value: GameState.totalAnswered > 0
                          ? '${(GameState.totalCorrect / GameState.totalAnswered * 100).toInt()}%'
                          : '-',
                      label: 'Başarı',
                      color: Colors.greenAccent,
                    ),
                    const SizedBox(width: 10),
                    _MiniStatCard(
                      emoji: '💎',
                      value: '${GameState.totalXP}',
                      label: 'XP',
                      color: Colors.cyanAccent,
                    ),
                  ],
                ),

                const SizedBox(height: 28),

                // ── Streak Banner ──
                if (GameState.streak >= 3)
                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(bottom: 20),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFFF6B35), Color(0xFFFF3D00)],
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        const Text('🔥', style: TextStyle(fontSize: 28)),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${GameState.streak} Seri Doğru!',
                                style: GoogleFonts.poppins(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                'Bonus XP kazanıyorsun! Devam et!',
                                style: GoogleFonts.nunito(
                                  color: Colors.white70,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                // ── Mixed Play Button ──
                GestureDetector(
                  onTap: _openMixed,
                  child: AnimatedBuilder(
                    animation: _pulseController,
                    builder: (context, child) {
                      double scale = 1.0 + _pulseController.value * 0.02;
                      return Transform.scale(scale: scale, child: child);
                    },
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFf857a6), Color(0xFFff5858)],
                        ),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFFf857a6).withValues(alpha: 0.4),
                            blurRadius: 15,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: const Center(
                              child: Text('🎲', style: TextStyle(fontSize: 28)),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Karışık Soru Çöz',
                                  style: GoogleFonts.poppins(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                Text(
                                  'Tüm derslerden rastgele sorular',
                                  style: GoogleFonts.nunito(
                                    fontSize: 13,
                                    color: Colors.white70,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Icon(Icons.play_arrow_rounded,
                              color: Colors.white, size: 32),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                Text(
                  'Ders Seç',
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 12),

                // ── Subject Grid ──
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1.3,
                  children: Subject.values.map((s) {
                    int count = questionBank.where((q) => q.subject == s).length;
                    return GestureDetector(
                      onTap: () => _openSubject(s),
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(colors: s.gradient),
                          borderRadius: BorderRadius.circular(18),
                          boxShadow: [
                            BoxShadow(
                              color: s.color.withValues(alpha: 0.3),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(s.emoji, style: const TextStyle(fontSize: 32)),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  s.label,
                                  style: GoogleFonts.poppins(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                Text(
                                  '$count soru',
                                  style: GoogleFonts.nunito(
                                    fontSize: 12,
                                    color: Colors.white70,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MiniStatCard extends StatelessWidget {
  final String emoji, value, label;
  final Color color;

  const _MiniStatCard({
    required this.emoji,
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 2),
            Text(
              value,
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            Text(
              label,
              style: GoogleFonts.nunito(fontSize: 11, color: Colors.white60),
            ),
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════
// Quiz Screen
// ═══════════════════════════════════════════

class QuizScreen extends StatefulWidget {
  final Subject? subject; // null = mixed

  const QuizScreen({super.key, required this.subject});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> with TickerProviderStateMixin {
  late List<Question> _questions;
  int _index = 0;
  int _sessionCorrect = 0;
  int? _selected;
  bool _answered = false;
  bool _showExplanation = false;

  // Timer
  int _timeLeft = 30;
  Timer? _timer;

  // Animations
  late AnimationController _cardAnim;

  @override
  void initState() {
    super.initState();
    _questions = List.from(
      widget.subject != null
          ? questionBank.where((q) => q.subject == widget.subject)
          : questionBank,
    )..shuffle();
    _questions = _questions.take(min(10, _questions.length)).toList();

    _cardAnim = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _cardAnim.forward();
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _cardAnim.dispose();
    super.dispose();
  }

  void _startTimer() {
    _timeLeft = 30;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) { t.cancel(); return; }
      setState(() {
        _timeLeft--;
        if (_timeLeft <= 0) {
          t.cancel();
          _selectAnswer(-1); // Süre bitti = yanlış
        }
      });
    });
  }

  Question get _currentQ => _questions[_index];

  void _selectAnswer(int idx) {
    if (_answered) return;
    _timer?.cancel();

    bool correct = idx == _currentQ.correctIndex;

    setState(() {
      _selected = idx;
      _answered = true;
      if (correct) {
        _sessionCorrect++;
        GameState.addCorrect(_currentQ.difficulty);
      } else {
        GameState.addWrong();
      }
    });

    Future.delayed(const Duration(milliseconds: 600), () {
      if (mounted) setState(() => _showExplanation = true);
    });
  }

  void _next() {
    if (_index < _questions.length - 1) {
      _cardAnim.reset();
      setState(() {
        _index++;
        _selected = null;
        _answered = false;
        _showExplanation = false;
      });
      _cardAnim.forward();
      _startTimer();
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => ResultScreen(
            correct: _sessionCorrect,
            total: _questions.length,
            subject: widget.subject,
          ),
        ),
      );
    }
  }

  Color get _subjectColor => widget.subject?.color ?? const Color(0xFFf857a6);

  @override
  Widget build(BuildContext context) {
    final q = _currentQ;
    final progress = (_index + 1) / _questions.length;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Column(
          children: [
            // ── Top Bar ──
            Container(
              padding: const EdgeInsets.fromLTRB(8, 8, 16, 12),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.close_rounded),
                      ),
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: LinearProgressIndicator(
                            value: progress,
                            minHeight: 8,
                            backgroundColor: Colors.grey[200],
                            valueColor: AlwaysStoppedAnimation(_subjectColor),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      // Timer
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: _timeLeft <= 10
                              ? Colors.red.withValues(alpha: 0.1)
                              : Colors.grey[100],
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: _timeLeft <= 10 ? Colors.red : Colors.grey[300]!,
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.timer_outlined,
                              size: 16,
                              color: _timeLeft <= 10 ? Colors.red : Colors.grey[600],
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '$_timeLeft',
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: _timeLeft <= 10 ? Colors.red : Colors.grey[700],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  // Streak & Score
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (GameState.streak >= 2)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.orange.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            '🔥 ${GameState.streak} Seri',
                            style: GoogleFonts.nunito(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Colors.deepOrange,
                            ),
                          ),
                        ),
                      const SizedBox(width: 8),
                      Text(
                        '${q.subject.emoji} ${q.subject.label}',
                        style: GoogleFonts.nunito(
                          fontSize: 13,
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '⭐ $_sessionCorrect/$_index',
                        style: GoogleFonts.nunito(
                          fontSize: 12,
                          color: Colors.grey[500],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // ── Question Area ──
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: ScaleTransition(
                  scale: CurvedAnimation(parent: _cardAnim, curve: Curves.easeOutBack),
                  child: Column(
                    children: [
                      // Difficulty badge
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(3, (i) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 2),
                            child: Icon(
                              Icons.star_rounded,
                              size: 18,
                              color: i < q.difficulty
                                  ? Colors.amberAccent
                                  : Colors.grey[300],
                            ),
                          );
                        }),
                      ),
                      const SizedBox(height: 8),

                      // Question Card
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: _subjectColor.withValues(alpha: 0.15),
                              blurRadius: 15,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 4),
                              decoration: BoxDecoration(
                                color: q.subject.color.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                'Soru ${_index + 1}/${_questions.length}',
                                style: GoogleFonts.nunito(
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                  color: q.subject.color,
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              q.text,
                              textAlign: TextAlign.center,
                              style: GoogleFonts.nunito(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey[800],
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 16),

                      // ── Options ──
                      ...List.generate(q.options.length, (i) {
                        bool isCorrect = i == q.correctIndex;
                        bool isSelected = i == _selected;

                        Color bg = Colors.white;
                        Color border = Colors.grey[200]!;
                        Widget? trailing;

                        if (_answered) {
                          if (isCorrect) {
                            bg = const Color(0xFFE8F5E9);
                            border = Colors.green;
                            trailing = const Icon(Icons.check_circle_rounded,
                                color: Colors.green, size: 24);
                          } else if (isSelected) {
                            bg = const Color(0xFFFFEBEE);
                            border = Colors.red;
                            trailing = const Icon(Icons.cancel_rounded,
                                color: Colors.red, size: 24);
                          }
                        }

                        String letter = String.fromCharCode(65 + i);
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: GestureDetector(
                            onTap: () => _selectAnswer(i),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 14),
                              decoration: BoxDecoration(
                                color: bg,
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(color: border, width: 2),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 32,
                                    height: 32,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: q.subject.color.withValues(alpha: 0.1),
                                    ),
                                    child: Center(
                                      child: Text(
                                        letter,
                                        style: GoogleFonts.poppins(
                                          fontWeight: FontWeight.bold,
                                          color: q.subject.color,
                                          fontSize: 14,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      q.options[i],
                                      style: GoogleFonts.nunito(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.grey[800],
                                      ),
                                    ),
                                  ),
                                  if (trailing != null) trailing,
                                ],
                              ),
                            ),
                          ),
                        );
                      }),

                      // ── Explanation ──
                      if (_showExplanation)
                        Container(
                          width: double.infinity,
                          margin: const EdgeInsets.only(top: 4),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.blue[50],
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: Colors.blue[200]!),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '💡 Açıklama',
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.blue[800],
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                q.explanation,
                                style: GoogleFonts.nunito(
                                  fontSize: 14,
                                  color: Colors.blue[900],
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              if (_answered && _selected == q.correctIndex &&
                                  GameState.streak >= 2)
                                Padding(
                                  padding: const EdgeInsets.only(top: 8),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: Colors.orange.withValues(alpha: 0.1),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      '🔥 ${GameState.streak} seri! Bonus XP!',
                                      style: GoogleFonts.nunito(
                                        fontSize: 13,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.deepOrange,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),

                      // ── Next ──
                      if (_answered)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 20),
                          child: SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: _next,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: _subjectColor,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(vertical: 14),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                elevation: 4,
                              ),
                              child: Text(
                                _index < _questions.length - 1
                                    ? 'Sonraki Soru ➡️'
                                    : 'Sonuçları Gör 🎉',
                                style: GoogleFonts.poppins(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),

                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════
// Result Screen
// ═══════════════════════════════════════════

class ResultScreen extends StatefulWidget {
  final int correct;
  final int total;
  final Subject? subject;

  const ResultScreen({
    super.key,
    required this.correct,
    required this.total,
    this.subject,
  });

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _anim;

  @override
  void initState() {
    super.initState();
    _anim = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..forward();
  }

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  double get _pct => widget.correct / widget.total;

  String get _emoji {
    if (_pct >= 0.9) return '🏆';
    if (_pct >= 0.7) return '🌟';
    if (_pct >= 0.5) return '💪';
    return '📖';
  }

  String get _message {
    if (_pct >= 0.9) return 'Muhteşem! Sınava hazırsın!';
    if (_pct >= 0.7) return 'Çok iyi! Az kaldı mükemmele!';
    if (_pct >= 0.5) return 'Fena değil! Biraz daha çalış!';
    return 'Tekrar et, pratik yapmaya devam!';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF667eea), Color(0xFF764ba2)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ScaleTransition(
                scale: CurvedAnimation(parent: _anim, curve: Curves.elasticOut),
                child: Column(
                  children: [
                    Text(_emoji, style: const TextStyle(fontSize: 70)),
                    const SizedBox(height: 16),
                    Text(
                      'Tur Bitti!',
                      style: GoogleFonts.poppins(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Score Card
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.1),
                            blurRadius: 20,
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Text(
                            '${widget.correct}/${widget.total}',
                            style: GoogleFonts.poppins(
                              fontSize: 42,
                              fontWeight: FontWeight.bold,
                              color: _pct >= 0.7 ? Colors.green : Colors.orange,
                            ),
                          ),
                          Text(
                            _message,
                            textAlign: TextAlign.center,
                            style: GoogleFonts.nunito(
                              fontSize: 16,
                              color: Colors.grey[700],
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const Divider(height: 30),

                          // Stats
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _ResultStat(
                                label: 'Seviye',
                                value: 'Lv${GameState.level}',
                                emoji: '⭐',
                              ),
                              _ResultStat(
                                label: 'Toplam XP',
                                value: '${GameState.totalXP}',
                                emoji: '💎',
                              ),
                              _ResultStat(
                                label: 'En İyi Seri',
                                value: '${GameState.bestStreak}',
                                emoji: '🔥',
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 28),

                    // Play Again
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  QuizScreen(subject: widget.subject),
                            ),
                          );
                        },
                        icon: const Text('🔄', style: TextStyle(fontSize: 20)),
                        label: Text(
                          'Tekrar Oyna',
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: const Color(0xFF764ba2),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    TextButton(
                      onPressed: () {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (_) => const HomeScreen()),
                          (_) => false,
                        );
                      },
                      child: Text(
                        '🏠 Ana Sayfa',
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          color: Colors.white,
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

class _ResultStat extends StatelessWidget {
  final String label, value, emoji;

  const _ResultStat({
    required this.label,
    required this.value,
    required this.emoji,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(emoji, style: const TextStyle(fontSize: 24)),
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.grey[800],
          ),
        ),
        Text(
          label,
          style: GoogleFonts.nunito(fontSize: 12, color: Colors.grey[500]),
        ),
      ],
    );
  }
}
