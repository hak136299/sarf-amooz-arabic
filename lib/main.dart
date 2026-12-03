import 'dart:math' as math;
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const SarfAmoozApp());
}

const Color navy = Color(0xFF102A56);
const Color blue = Color(0xFFB9D9FF);
const Color green = Color(0xFFD9F5A8);
const Color pink = Color(0xFFFFC5C5);
const Color purple = Color(0xFFE5D5FF);

class SarfAmoozApp extends StatelessWidget {
  const SarfAmoozApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'صرف‌آموز عربی',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Arial',
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF16834A)),
        scaffoldBackgroundColor: const Color(0xFFF1F8F3),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF176B3A),
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      home: const HomePage(),
    );
  }
}

class AppStats {
  // آمار فقط تا زمان باز بودن برنامه در حافظه می‌ماند و ذخیره دائمی ندارد.
  static int exams = 0;
  static int correct = 0;
  static int answered = 0;
  static final List<String> mistakes = [];
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _go(BuildContext context, Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    final items = <_MenuItem>[
      _MenuItem('آموزش فعل ماضی', 'جدول ۱۴ صیغه با فعل ذَهَبَ', Icons.history,
          () => _go(context, const LessonPage(kind: LessonKind.mazi))),
      _MenuItem('آموزش فعل مضارع', 'جدول ۱۴ صیغه با فعل يَذْهَبُ', Icons.autorenew,
          () => _go(context, const LessonPage(kind: LessonKind.mozare))),
      _MenuItem('آموزش فعل مستقبل', 'ساخت آینده با سَـ', Icons.event,
          () => _go(context, const LessonPage(kind: LessonKind.future))),
      _MenuItem('فعل امر و نهی', '۶ صیغه مخاطب', Icons.record_voice_over,
          () => _go(context, const LessonPage(kind: LessonKind.amr))),
      _MenuItem('آزمون', '۱۰ سؤال تصادفی', Icons.quiz_outlined,
          () => _go(context, const ExamPage())),
      _MenuItem('تمرین تکمیل جدول', 'انتخاب پاسخ مناسب برای خانه خالی جدول', Icons.table_chart,
          () => _go(context, const TableCompletionPage())),
      _MenuItem('صرف فعل دلخواه', 'ورود فقط سه حرف ریشه فعل', Icons.spellcheck,
          () => _go(context, const CustomVerbPage())),
    ];

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('صرف‌آموز عربی'),
          actions: [
            IconButton(
              tooltip: 'درباره برنامه',
              onPressed: () => _go(context, const AboutPage()),
              icon: const Icon(Icons.info_outline),
            ),
            IconButton(
              tooltip: 'خروج',
              onPressed: () async {
                final shouldExit = await showDialog<bool>(
                  context: context,
                  builder: (dialogContext) => AlertDialog(
                    title: const Text('خروج از برنامه'),
                    content: const Text('آیا می‌خواهید از برنامه خارج شوید؟'),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: const Text('انصراف')),
                      FilledButton(onPressed: () => Navigator.pop(dialogContext, true), child: const Text('خروج')),
                    ],
                  ),
                );
                if (shouldExit == true) {
                  await SystemNavigator.pop();
                  exit(0);
                }
              },
              icon: const Icon(Icons.exit_to_app),
            ),
          ],
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 8),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 12),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF126B3B), Color(0xFF239B5A)],
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.menu_book_rounded, color: Colors.white, size: 34),
                    SizedBox(height: 4),
                    Text('آموزش صرف افعال عربی', style: TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.bold)),
                    SizedBox(height: 2),
                    Text('ویژه پایه‌های هفتم، هشتم و نهم', style: TextStyle(color: Colors.white, fontSize: 13)),
                  ],
                ),
              ),
            ),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.fromLTRB(12, 2, 12, 8),
                itemCount: items.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 9,
                  mainAxisSpacing: 9,
                  mainAxisExtent: 76,
                ),
                itemBuilder: (context, index) {
                  final item = items[index];
                  return Material(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(13),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(13),
                      onTap: item.onTap,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
                        decoration: BoxDecoration(
                          border: Border.all(color: const Color(0xFF9BCBAA), width: 1.2),
                          borderRadius: BorderRadius.circular(13),
                        ),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 18,
                              backgroundColor: const Color(0xFFE2F3E7),
                              child: Icon(item.icon, color: const Color(0xFF176B3A), size: 21),
                            ),
                            const SizedBox(width: 7),
                            Expanded(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(item.title, maxLines: 2, overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5, color: Color(0xFF174D2D))),
                                  const SizedBox(height: 2),
                                  Text(item.subtitle, maxLines: 1, overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(fontSize: 10, color: Colors.black54)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 6),
              color: const Color(0xFFE3F1E7),
              child: const Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('HAKnet', style: TextStyle(color: Color(0xFF176B3A), fontSize: 17, fontWeight: FontWeight.bold)),
                  Text('نسخه 1.0.0', style: TextStyle(color: Colors.black54, fontSize: 11)),
                ],
              ),
            ),
          ],
        )
      ),
    );
  }
}

class _MenuItem {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;
  _MenuItem(this.title, this.subtitle, this.icon, this.onTap);
}

enum LessonKind { mazi, mozare, future, amr }

class VerbRow {
  final String group;
  final String gender;
  final String fullName;
  final String pronoun;
  final String past;
  final String present;
  final String future;
  final String imperative;
  final String prohibition;
  final String meaning;
  final String presentMeaning;
  final String futureMeaning;

  const VerbRow({
    required this.group,
    required this.gender,
    required this.fullName,
    required this.pronoun,
    required this.past,
    required this.present,
    required this.future,
    required this.imperative,
    required this.prohibition,
    required this.meaning,
    required this.presentMeaning,
    required this.futureMeaning,
  });
}

class VerbSet {
  final String root;
  final List<VerbRow> rows;
  const VerbSet(this.root, this.rows);

  static const List<String> pronouns = [
    'هُوَ', 'هُما', 'هُمْ', 'هِيَ', 'هُما', 'هُنَّ',
    'أَنْتَ', 'أَنْتُما', 'أَنْتُمْ', 'أَنْتِ', 'أَنْتُما', 'أَنْتُنَّ',
    'أَنا', 'نَحْنُ',
  ];

  static const List<String> groups = [
    'غایب', 'غایب', 'غایب', 'غایب', 'غایب', 'غایب',
    'مخاطب', 'مخاطب', 'مخاطب', 'مخاطب', 'مخاطب', 'مخاطب',
    'متکلم', 'متکلم',
  ];

  static const List<String> genders = [
    'مذکر', 'مذکر', 'مذکر', 'مؤنث', 'مؤنث', 'مؤنث',
    'مذکر', 'مذکر', 'مذکر', 'مؤنث', 'مؤنث', 'مؤنث',
    'مشترک', 'مشترک',
  ];

  static const List<String> fullNames = [
    'مفرد مذکر غایب', 'مثنی مذکر غایب', 'جمع مذکر غایب',
    'مفرد مؤنث غایب', 'مثنی مؤنث غایب', 'جمع مؤنث غایب',
    'مفرد مذکر مخاطب', 'مثنی مذکر مخاطب', 'جمع مذکر مخاطب',
    'مفرد مؤنث مخاطب', 'مثنی مؤنث مخاطب', 'جمع مؤنث مخاطب',
    'متکلم وحده', 'متکلم مع الغیر',
  ];

  static const List<String> meanings = [
    'او رفت', 'آن دو مرد رفتند', 'آن مردان رفتند',
    'او رفت', 'آن دو زن رفتند', 'آن زنان رفتند',
    'تو رفتی', 'شما دو نفر رفتید', 'شما مردان رفتید',
    'تو رفتی', 'شما دو نفر رفتید', 'شما زنان رفتید',
    'من رفتم', 'ما رفتیم',
  ];

  static const List<String> presentMeanings = [
    'او (مرد) می‌رود', 'آن دو مرد می‌روند', 'آن مردان می‌روند',
    'او (زن) می‌رود', 'آن دو زن می‌روند', 'آن زنان می‌روند',
    'تو (مرد) می‌روی', 'شما دو نفر می‌روید', 'شما مردان می‌روید',
    'تو (زن) می‌روی', 'شما دو نفر می‌روید', 'شما زنان می‌روید',
    'من می‌روم', 'ما می‌رویم',
  ];

  static const List<String> futureMeanings = [
    'او (مرد) خواهد رفت', 'آن دو مرد خواهند رفت', 'آن مردان خواهند رفت',
    'او (زن) خواهد رفت', 'آن دو زن خواهند رفت', 'آن زنان خواهند رفت',
    'تو (مرد) خواهی رفت', 'شما دو نفر خواهید رفت', 'شما مردان خواهید رفت',
    'تو (زن) خواهی رفت', 'شما دو نفر خواهید رفت', 'شما زنان خواهید رفت',
    'من خواهم رفت', 'ما خواهیم رفت',
  ];

  factory VerbSet.fromRoot(String rawRoot) {
    final normalized = rawRoot
        .replaceAll(' ', '')
        .replaceAll('ک', 'ك')
        .replaceAll('ی', 'ي')
        .replaceAll('ى', 'ي');
    final letters = normalized.runes
        .where((r) => !(r >= 0x064B && r <= 0x065F) && r != 0x0670)
        .map(String.fromCharCode)
        .toList();
    if (letters.length != 3) {
      throw const FormatException('ریشه باید دقیقاً سه حرف داشته باشد.');
    }
    final f = letters[0];
    final a = letters[1];
    final l = letters[2];

    // الگوی ثابت آموزشی: فَعَلَ ـ يَفْعَلُ مانند ذَهَبَ ـ يَذْهَبُ
    final pastBase = '${f}َ${a}َ${l}َ';
    final past = <String>[
      pastBase,
      '${f}َ${a}َ${l}َا',
      '${f}َ${a}َ${l}ُوا',
      '${f}َ${a}َ${l}َتْ',
      '${f}َ${a}َ${l}َتَا',
      '${f}َ${a}َ${l}ْنَ',
      '${f}َ${a}َ${l}ْتَ',
      '${f}َ${a}َ${l}ْتُما',
      '${f}َ${a}َ${l}ْتُمْ',
      '${f}َ${a}َ${l}ْتِ',
      '${f}َ${a}َ${l}ْتُما',
      '${f}َ${a}َ${l}ْتُنَّ',
      '${f}َ${a}َ${l}ْتُ',
      '${f}َ${a}َ${l}ْنا',
    ];
    final present = <String>[
      'يَ${f}ْ${a}َ${l}ُ',
      'يَ${f}ْ${a}َ${l}َانِ',
      'يَ${f}ْ${a}َ${l}ُونَ',
      'تَ${f}ْ${a}َ${l}ُ',
      'تَ${f}ْ${a}َ${l}َانِ',
      'يَ${f}ْ${a}َ${l}ْنَ',
      'تَ${f}ْ${a}َ${l}ُ',
      'تَ${f}ْ${a}َ${l}َانِ',
      'تَ${f}ْ${a}َ${l}ُونَ',
      'تَ${f}ْ${a}َ${l}ِينَ',
      'تَ${f}ْ${a}َ${l}َانِ',
      'تَ${f}ْ${a}َ${l}ْنَ',
      'أَ${f}ْ${a}َ${l}ُ',
      'نَ${f}ْ${a}َ${l}ُ',
    ];
    final future = present.map((v) => 'سَ$v').toList();

    final commandStem = 'اِ${f}ْ${a}َ${l}';
    final imperative = <String>[
      '${commandStem}ْ',
      '${commandStem}َا',
      '${commandStem}ُوا',
      '${commandStem}ِي',
      '${commandStem}َا',
      '${f}ْ${a}َ${l}ْنَ',
    ];
    final prohibition = <String>[
      'لا تَ${f}ْ${a}َ${l}ْ',
      'لا تَ${f}ْ${a}َ${l}َا',
      'لا تَ${f}ْ${a}َ${l}ُوا',
      'لا تَ${f}ْ${a}َ${l}ِي',
      'لا تَ${f}ْ${a}َ${l}َا',
      'لا تَ${f}ْ${a}َ${l}ْنَ',
    ];

    final rows = <VerbRow>[];
    for (var i = 0; i < 14; i++) {
      rows.add(VerbRow(
        group: groups[i],
        gender: genders[i],
        fullName: fullNames[i],
        pronoun: pronouns[i],
        past: past[i],
        present: present[i],
        future: future[i],
        imperative: i >= 6 && i <= 11 ? imperative[i - 6] : '—',
        prohibition: i >= 6 && i <= 11 ? prohibition[i - 6] : '—',
        meaning: normalized == 'ذهب' ? meanings[i] : '—',
        presentMeaning: normalized == 'ذهب' ? presentMeanings[i] : '—',
        futureMeaning: normalized == 'ذهب' ? futureMeanings[i] : '—',
      ));
    }
    return VerbSet(normalized, rows);
  }

  static VerbSet get defaultSet => VerbSet.fromRoot('ذهب');
}

class LessonPage extends StatelessWidget {
  final LessonKind kind;
  const LessonPage({super.key, required this.kind});

  String get title => switch (kind) {
        LessonKind.mazi => 'آموزش فعل ماضی',
        LessonKind.mozare => 'آموزش فعل مضارع',
        LessonKind.future => 'آموزش فعل مستقبل',
        LessonKind.amr => 'آموزش فعل امر و نهی',
      };

  @override
  Widget build(BuildContext context) {
    final set = VerbSet.defaultSet;
    final isMazi = kind == LessonKind.mazi;
    final isMozare = kind == LessonKind.mozare;
    final isFuture = kind == LessonKind.future;
    final columnTitle = isMazi ? 'ماضی' : isMozare ? 'مضارع' : isFuture ? 'مستقبل' : 'امر / نهی';
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: Text(title)),
        body: ListView(
          padding: const EdgeInsets.all(12),
          children: [
            _InfoCard(
              title: columnTitle,
              text: isMazi
                  ? 'فعل ماضی انجام کار در گذشته را نشان می‌دهد. نمونه: ذَهَبَ یعنی رفت.'
                  : isMozare
                      ? 'فعل مضارع انجام کار در زمان حال را نشان می‌دهد. نمونه: يَذْهَبُ یعنی می‌رود.'
                      : isFuture
                          ? 'با افزودن «سَـ» به ابتدای فعل مضارع، زمان آینده ساخته می‌شود؛ مانند سَيَذْهَبُ یعنی خواهد رفت.'
                          : 'امر برای درخواست انجام کار و نهی برای درخواست ترک کار به‌کار می‌رود.',
            ),
            if (isFuture) ...[
              const SizedBox(height: 8),
              const _InfoCard(
                title: 'نمونه جمله‌های مستقبل',
                text: 'سَيَذْهَبُ عَلِيٌّ إِلَى الْمَدْرَسَةِ = علی به مدرسه خواهد رفت.\nسَوْفَ نَذْهَبُ إِلَى الْحَدِيقَةِ = ما به پارک خواهیم رفت.\nسَأَذْهَبُ غَدًا = من فردا خواهم رفت.',
              ),
            ],
            const SizedBox(height: 12),
            if (kind == LessonKind.mazi || kind == LessonKind.mozare || kind == LessonKind.future)
              _ConjugationTable(
                set: set,
                valueType: isMazi ? VerbValueType.past : isMozare ? VerbValueType.present : VerbValueType.future,
              )
            else
              _AmrTable(set: set),
            const SizedBox(height: 12),
            const _InfoCard(
              title: 'الگوی آموزشی',
              text: 'در این برنامه برای آموزش ساخت فعل دلخواه از یک الگوی ثابت استفاده می‌شود: ذَهَبَ ـ يَذْهَبُ. برای فعل‌های دیگر نیز همین وزن روی سه حرف ریشه اعمال می‌شود.',
            ),
          ],
        ),
      ),
    );
  }
}

enum VerbValueType { past, present, future }

class _ConjugationTable extends StatelessWidget {
  final VerbSet set;
  final VerbValueType valueType;
  const _ConjugationTable({required this.set, required this.valueType});

  String _verb(VerbRow row) => switch (valueType) {
        VerbValueType.past => row.past,
        VerbValueType.present => row.present,
        VerbValueType.future => row.future,
      };

  String _meaning(VerbRow row) => switch (valueType) {
        VerbValueType.past => row.meaning,
        VerbValueType.present => row.presentMeaning,
        VerbValueType.future => row.futureMeaning,
      };

  Color _groupColor(String group) => group == 'غایب' ? blue : group == 'مخاطب' ? green : pink;

  @override
  Widget build(BuildContext context) {
    final title = valueType == VerbValueType.past ? 'جدول صرف فعل ماضی' : valueType == VerbValueType.present ? 'جدول صرف فعل مضارع' : 'جدول صرف فعل مستقبل';
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: valueType == VerbValueType.past
                ? [const Color(0xFF176B3A), const Color(0xFF42A66A)]
                : [const Color(0xFF23834D), const Color(0xFF65B982)]),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Text(title, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 19)),
        ),
        const SizedBox(height: 8),
        Text('نمونه: ${_verb(set.rows.first)}  ـ  ${_meaning(set.rows.first)}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        _group('غایب', set.rows.take(6).toList(), _groupColor('غایب'), _verb),
        _group('مخاطب', set.rows.skip(6).take(6).toList(), _groupColor('مخاطب'), _verb),
        _group('متکلم', set.rows.skip(12).toList(), _groupColor('متکلم'), _verb),
      ],
    );
  }

  Widget _group(String title, List<VerbRow> rows, Color color, String Function(VerbRow) verb) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(color: color, border: Border.all(color: const Color(0xFF46516B)), borderRadius: BorderRadius.circular(8)),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 7),
            decoration: BoxDecoration(color: color.withOpacity(.9), borderRadius: const BorderRadius.vertical(top: Radius.circular(7))),
            child: Text(title, textAlign: TextAlign.center, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              headingRowHeight: 42,
              dataRowMinHeight: 42,
              dataRowMaxHeight: 52,
              horizontalMargin: 10,
              columnSpacing: 18,
              headingRowColor: WidgetStateProperty.all(const Color(0xFFE3F1E7)),
              columns: const [
                DataColumn(label: Text('جنسیت')),
                DataColumn(label: Text('نام کامل صیغه')),
                DataColumn(label: Text('ضمیر')),
                DataColumn(label: Text('فعل')),
                DataColumn(label: Text('ترجمه')),
              ],
              rows: rows.map((r) => DataRow(cells: [
                DataCell(Text(r.gender)),
                DataCell(Text(r.fullName)),
                DataCell(Text(r.pronoun, style: const TextStyle(fontSize: 17))),
                DataCell(Text(verb(r), style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold))),
                DataCell(Text(_meaning(r))),
              ])).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _AmrTable extends StatelessWidget {
  final VerbSet set;
  const _AmrTable({required this.set});
  @override
  Widget build(BuildContext context) {
    final rows = set.rows.skip(6).take(6).toList();
    return Column(children: [
      const Text('امر و نهی ـ ۶ صیغه مخاطب', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 19)),
      const SizedBox(height: 8),
      SingleChildScrollView(scrollDirection: Axis.horizontal, child: DataTable(
        columns: const [DataColumn(label: Text('نام صیغه')), DataColumn(label: Text('ضمیر')), DataColumn(label: Text('امر')), DataColumn(label: Text('نهی'))],
        rows: rows.map((r) => DataRow(cells: [DataCell(Text(r.fullName)), DataCell(Text(r.pronoun)), DataCell(Text(r.imperative, style: const TextStyle(fontSize: 19))), DataCell(Text(r.prohibition, style: const TextStyle(fontSize: 19)))] )).toList(),
      )),
    ]);
  }
}

class _InfoCard extends StatelessWidget {
  final String title;
  final String text;
  const _InfoCard({required this.title, required this.text});
  @override
  Widget build(BuildContext context) => Card(
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF176B3A))),
            const SizedBox(height: 7),
            Text(text, style: const TextStyle(height: 1.7)),
          ]),
        ),
      );
}

class CustomVerbPage extends StatefulWidget {
  const CustomVerbPage({super.key});
  @override
  State<CustomVerbPage> createState() => _CustomVerbPageState();
}

class _CustomVerbPageState extends State<CustomVerbPage> {
  final rootController = TextEditingController();
  VerbSet? result;
  String message = '';

  void buildTable() {
    try {
      final set = VerbSet.fromRoot(rootController.text);
      setState(() {
        result = set;
        message = 'جدول با الگوی ذَهَبَ ـ يَذْهَبُ ساخته شد.';
      });
    } on FormatException catch (e) {
      setState(() {
        result = null;
        message = e.message;
      });
    }
  }

  @override
  void dispose() {
    rootController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          appBar: AppBar(title: const Text('صرف فعل دلخواه')),
          body: ListView(padding: const EdgeInsets.all(14), children: [
            const _InfoCard(
              title: 'ساخت جدول با ریشه دلخواه',
              text: 'فقط سه حرف ریشه فعل را وارد کن. برنامه بدون نیاز به حرکت‌گذاری، جدول ۱۴ صیغه ماضی، مضارع و مستقبل و همچنین امر و نهی را با الگوی ثابت ذَهَبَ ـ يَذْهَبُ می‌سازد.',
            ),
            const SizedBox(height: 12),
            TextField(
              controller: rootController,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 26),
              decoration: const InputDecoration(labelText: 'ریشه سه‌حرفی فعل', hintText: 'مثلاً كتب', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 10),
            FilledButton.icon(onPressed: buildTable, icon: const Icon(Icons.table_chart), label: const Text('ساخت جدول')),
            if (message.isNotEmpty) Padding(padding: const EdgeInsets.symmetric(vertical: 10), child: Text(message, textAlign: TextAlign.center, style: const TextStyle(color: Color(0xFF176B3A), fontWeight: FontWeight.bold))),
            if (result != null) ...[
              _ConjugationTable(set: result!, valueType: VerbValueType.past),
              const SizedBox(height: 12),
              _ConjugationTable(set: result!, valueType: VerbValueType.present),
              const SizedBox(height: 12),
              _ConjugationTable(set: result!, valueType: VerbValueType.future),
              const SizedBox(height: 12),
              _AmrTable(set: result!),
              const SizedBox(height: 12),
            ],
          ]),
        ),
      );
}



enum _TableCellType { pronoun, verb }

class _TableQuestion {
  final int rowIndex;
  final _TableCellType cellType;
  final String answer;
  final List<String> options;

  const _TableQuestion({
    required this.rowIndex,
    required this.cellType,
    required this.answer,
    required this.options,
  });
}

class TableCompletionPage extends StatefulWidget {
  const TableCompletionPage({super.key});

  @override
  State<TableCompletionPage> createState() => _TableCompletionPageState();
}

class _TableCompletionPageState extends State<TableCompletionPage> {
  final VerbSet set = VerbSet.defaultSet;
  LessonKind selectedTense = LessonKind.mazi;
  late List<_TableQuestion> questions;
  final Map<int, String> completedPronouns = {};
  final Map<int, String> completedVerbs = {};
  int index = 0;
  int score = 0;
  String? selected;

  String get tenseTitle => switch (selectedTense) {
        LessonKind.mazi => 'ماضی',
        LessonKind.mozare => 'مضارع',
        LessonKind.future => 'مستقبل',
        LessonKind.amr => 'ماضی',
      };

  String verbForRow(VerbRow row) => switch (selectedTense) {
        LessonKind.mazi => row.past,
        LessonKind.mozare => row.present,
        LessonKind.future => row.future,
        LessonKind.amr => row.past,
      };

  List<_TableQuestion> _makeQuestions() {
    final random = math.Random();
    final generated = <_TableQuestion>[];

    for (var rowIndex = 0; rowIndex < set.rows.length; rowIndex++) {
      final answer = set.rows[rowIndex].pronoun;
      final choices = set.rows.map((row) => row.pronoun).toSet().toList()
        ..remove(answer)
        ..shuffle(random);
      final options = <String>[answer, ...choices.take(3)]..shuffle(random);
      generated.add(_TableQuestion(
        rowIndex: rowIndex,
        cellType: _TableCellType.pronoun,
        answer: answer,
        options: options,
      ));
    }

    final allVerbs = set.rows.map(verbForRow).toSet().toList();
    for (var rowIndex = 0; rowIndex < set.rows.length; rowIndex++) {
      final answer = verbForRow(set.rows[rowIndex]);
      final choices = List<String>.from(allVerbs)
        ..remove(answer)
        ..shuffle(random);
      final options = <String>[answer, ...choices.take(3)]..shuffle(random);
      generated.add(_TableQuestion(
        rowIndex: rowIndex,
        cellType: _TableCellType.verb,
        answer: answer,
        options: options,
      ));
    }

    generated.shuffle(random);
    return generated;
  }

  @override
  void initState() {
    super.initState();
    questions = _makeQuestions();
  }

  void _changeTense(LessonKind kind) {
    if (selectedTense == kind) return;
    setState(() {
      selectedTense = kind;
      completedPronouns.clear();
      completedVerbs.clear();
      index = 0;
      score = 0;
      selected = null;
      questions = _makeQuestions();
    });
  }

  void _next() {
    if (selected == null) return;
    final question = questions[index];
    setState(() {
      if (question.cellType == _TableCellType.pronoun) {
        completedPronouns[question.rowIndex] = selected!;
      } else {
        completedVerbs[question.rowIndex] = selected!;
      }
      if (index == questions.length - 1) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => TableCompletionResultPage(
              score: score,
              total: questions.length,
            ),
          ),
        );
      } else {
        index++;
        selected = null;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final question = questions[index];
    final cellName = question.cellType == _TableCellType.pronoun ? 'ضمیر' : 'فعل $tenseTitle';

    Widget groupTable(String group, List<int> indices, Color color) {
      return Container(
        margin: const EdgeInsets.only(bottom: 8),
        decoration: BoxDecoration(
          color: color,
          border: Border.all(color: const Color(0xFF46516B)),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(7),
              child: Text(group, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                headingRowHeight: 38,
                dataRowMinHeight: 40,
                dataRowMaxHeight: 46,
                columns: [
                  const DataColumn(label: Text('نام کامل صیغه')),
                  const DataColumn(label: Text('ضمیر')),
                  DataColumn(label: Text('فعل $tenseTitle')),
                ],
                rows: indices.map((i) {
                  final row = set.rows[i];
                  final isCurrentPronoun = question.rowIndex == i && question.cellType == _TableCellType.pronoun;
                  final isCurrentVerb = question.rowIndex == i && question.cellType == _TableCellType.verb;
                  return DataRow(cells: [
                    DataCell(Text(row.fullName)),
                    DataCell(Text(completedPronouns[i] ?? '', style: TextStyle(
                      fontSize: 17, fontWeight: FontWeight.bold,
                      color: isCurrentPronoun ? const Color(0xFF176B3A) : Colors.black,
                    ))),
                    DataCell(Text(completedVerbs[i] ?? '', style: TextStyle(
                      fontSize: 19, fontWeight: FontWeight.bold,
                      color: isCurrentVerb ? const Color(0xFF176B3A) : Colors.black,
                    ))),
                  ]);
                }).toList(),
              ),
            ),
          ],
        ),
      );
    }

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('تمرین تکمیل جدول')),
        body: ListView(
          padding: const EdgeInsets.all(12),
          children: [
            const Text('زمان فعل را انتخاب کن:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 7),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                ChoiceChip(label: const Text('ماضی'), selected: selectedTense == LessonKind.mazi,
                    onSelected: (_) => _changeTense(LessonKind.mazi)),
                ChoiceChip(label: const Text('مضارع'), selected: selectedTense == LessonKind.mozare,
                    onSelected: (_) => _changeTense(LessonKind.mozare)),
                ChoiceChip(label: const Text('مستقبل'), selected: selectedTense == LessonKind.future,
                    onSelected: (_) => _changeTense(LessonKind.future)),
              ],
            ),
            const SizedBox(height: 10),
            Text('سؤال ${index + 1} از ${questions.length}  |  امتیاز: $score',
                style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            LinearProgressIndicator(value: (index + 1) / questions.length),
            const SizedBox(height: 10),
            Text('در آغاز فقط نام صیغه‌ها نمایش داده می‌شود. ضمیر و فعل $tenseTitle را با پاسخ‌های چهارگزینه‌ای کامل کن.',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            groupTable('غایب', [0, 1, 2, 3, 4, 5], blue),
            groupTable('مخاطب', [6, 7, 8, 9, 10, 11], green),
            groupTable('متکلم', [12, 13], pink),
            const SizedBox(height: 8),
            Text('کدام $cellName برای «${set.rows[question.rowIndex].fullName}» درست است؟',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
            const SizedBox(height: 8),
            ...question.options.map((option) => Padding(
              padding: const EdgeInsets.only(bottom: 7),
              child: OutlinedButton(
                onPressed: selected == null ? () {
                  setState(() {
                    selected = option;
                    if (option == question.answer) score++;
                  });
                } : null,
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                  backgroundColor: selected == option
                      ? (option == question.answer ? const Color(0xFFD9F5A8) : const Color(0xFFFFC5C5))
                      : null,
                ),
                child: Text(option, style: const TextStyle(fontSize: 18)),
              ),
            )),
            const SizedBox(height: 8),
            FilledButton(
              onPressed: selected == null ? null : _next,
              child: Text(index == questions.length - 1 ? 'پایان تمرین' : 'ثبت پاسخ و سؤال بعدی'),
            ),
          ],
        ),
      ),
    );
  }
}

class TableCompletionResultPage extends StatelessWidget {
  final int score;
  final int total;

  const TableCompletionResultPage({
    super.key,
    required this.score,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('نتیجه تمرین تکمیل جدول')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.table_chart, size: 68, color: Color(0xFF176B3A)),
              const SizedBox(height: 16),
              Text(
                'پاسخ درست: $score از $total',
                style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
                child: const Text('بازگشت به صفحه اصلی'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Question {
  final String text;
  final List<String> options;
  final String answer;
  const _Question(this.text, this.options, this.answer);
}

class ExamPage extends StatefulWidget {
  const ExamPage({super.key});
  @override
  State<ExamPage> createState() => _ExamPageState();
}

class _ExamPageState extends State<ExamPage> {
  int index = 0;
  int score = 0;
  String? selected;
  late final List<_Question> questions;

  static const List<_Question> questionBank = [
    _Question('«ذَهَبَ» چه زمانی است؟', ['ماضی', 'مضارع', 'مستقبل', 'امر'], 'ماضی'),
    _Question('معنی «ذَهَبَ» چیست؟', ['رفت', 'می‌رود', 'خواهد رفت', 'برو'], 'رفت'),
    _Question('معنی «يَذْهَبُ» چیست؟', ['رفت', 'می‌رود', 'خواهد رفت', 'نرو'], 'می‌رود'),
    _Question('معنی «سَيَذْهَبُ» چیست؟', ['رفت', 'می‌رود', 'خواهد رفت', 'رفته است'], 'خواهد رفت'),
    _Question('«هِيَ» به کدام گروه اشاره دارد؟', ['غایب مؤنث', 'مخاطب مذکر', 'متکلم', 'غایب مذکر'], 'غایب مؤنث'),
    _Question('ضمیر «نَحْنُ» چه معنایی دارد؟', ['من', 'ما', 'تو', 'آنها'], 'ما'),
    _Question('«أَنْتِ» برای کدام صیغه است؟', ['مفرد مؤنث مخاطب', 'مفرد مذکر غایب', 'جمع مؤنث غایب', 'متکلم وحده'], 'مفرد مؤنث مخاطب'),
    _Question('«هُمْ» چه نوع ضمیری است؟', ['جمع مذکر غایب', 'مثنی مذکر غایب', 'جمع مؤنث غایب', 'جمع مذکر مخاطب'], 'جمع مذکر غایب'),
    _Question('فعل ماضی برای «أَنا» کدام است؟', ['ذَهَبْتُ', 'ذَهَبْنا', 'ذَهَبْتَ', 'ذَهَبُوا'], 'ذَهَبْتُ'),
    _Question('فعل ماضی برای «نَحْنُ» کدام است؟', ['ذَهَبْتُ', 'ذَهَبْنا', 'ذَهَبْتُمْ', 'ذَهَبَ'], 'ذَهَبْنا'),
    _Question('«تَذْهَبِينَ» برای کدام ضمیر است؟', ['أَنْتَ', 'أَنْتِ', 'هِيَ', 'هُنَّ'], 'أَنْتِ'),
    _Question('«يَذْهَبُونَ» برای کدام ضمیر است؟', ['هُمْ', 'هُما', 'أَنْتُمْ', 'نَحْنُ'], 'هُمْ'),
    _Question('امر فعل «ذَهَبَ» برای «أَنْتَ» چیست؟', ['اِذْهَبْ', 'ذَهَبَ', 'يَذْهَبُ', 'لا تَذْهَبْ'], 'اِذْهَبْ'),
    _Question('نهی برای «أَنْتَ» کدام است؟', ['لا تَذْهَبْ', 'اِذْهَبْ', 'ذَهَبْتَ', 'يَذْهَبُ'], 'لا تَذْهَبْ'),
    _Question('«ذَهَبُوا» برای کدام صیغه است؟', ['جمع مذکر غایب', 'جمع مذکر مخاطب', 'مثنی مذکر غایب', 'متکلم مع الغیر'], 'جمع مذکر غایب'),
    _Question('«ذَهَبْتُنَّ» برای کدام ضمیر است؟', ['أَنْتُنَّ', 'أَنْتُمْ', 'هُنَّ', 'أَنْتِ'], 'أَنْتُنَّ'),
    _Question('«هُما» در جدول غایب به چه معناست؟', ['آن دو', 'آنها مردان', 'شما دو نفر', 'ما'], 'آن دو'),
    _Question('«سَـ» در ابتدای فعل مضارع چه معنایی می‌دهد؟', ['آینده', 'گذشته', 'امر', 'نهی'], 'آینده'),
    _Question('«متکلم وحده» کدام ضمیر است؟', ['أَنا', 'نَحْنُ', 'هُوَ', 'أَنْتَ'], 'أَنا'),
    _Question('«متکلم مع الغیر» کدام ضمیر است؟', ['أَنا', 'نَحْنُ', 'هُمْ', 'هُنَّ'], 'نَحْنُ'),
  ];

  @override
  void initState() {
    super.initState();
    questions = List<_Question>.from(questionBank)..shuffle(math.Random());
    questions.removeRange(10, questions.length);
  }

  void finish() {
    if (!mounted) return;
    AppStats.exams++;
    AppStats.correct += score;
    AppStats.answered += index + (selected == null ? 0 : 1);
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => ResultPage(score: score, total: questions.length)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final q = questions[index];
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('آزمون')),
        body: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('سؤال ${index + 1} از ۱۰  |  امتیاز: $score'),
              const SizedBox(height: 20),
              LinearProgressIndicator(value: (index + 1) / 10, minHeight: 7),
              const SizedBox(height: 22),
              Text(q.text, style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
              const SizedBox(height: 18),
              ...q.options.map((o) => Padding(
                    padding: const EdgeInsets.only(bottom: 9),
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(52)),
                      onPressed: selected == null
                          ? () => setState(() {
                                selected = o;
                                AppStats.answered++;
                                if (o == q.answer) {
                                  score++;
                                } else {
                                  AppStats.mistakes.add(q.text);
                                }
                              })
                          : null,
                      child: Text(o, style: const TextStyle(fontSize: 17)),
                    ),
                  )),
              const Spacer(),
              FilledButton(
                onPressed: selected == null
                    ? null
                    : () {
                        if (index == questions.length - 1) {
                          finish();
                        } else {
                          setState(() {
                            index++;
                            selected = null;
                          });
                        }
                      },
                child: Text(index == questions.length - 1 ? 'ثبت نتیجه' : 'سؤال بعدی'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ResultPage extends StatelessWidget {
  final int score;
  final int total;
  const ResultPage({super.key, required this.score, required this.total});
  @override
  Widget build(BuildContext context) => Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          appBar: AppBar(title: const Text('نتیجه')),
          body: Center(
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              const Icon(Icons.emoji_events, size: 70, color: Colors.amber),
              const SizedBox(height: 16),
              Text('امتیاز شما: $score از $total', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              FilledButton(onPressed: () => Navigator.popUntil(context, (r) => r.isFirst), child: const Text('بازگشت به صفحه اصلی')),
            ]),
          ),
        ),
      );
}

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});
  @override
  Widget build(BuildContext context) => Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          appBar: AppBar(title: const Text('درباره برنامه')),
          body: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                const Icon(Icons.menu_book, size: 76, color: Color(0xFF176B3A)),
                const SizedBox(height: 18),
                const Text('صرف‌آموز عربی', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
                const SizedBox(height: 20),
                const Text('HAKnet', style: TextStyle(fontSize: 27, color: Color(0xFF176B3A), fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                const Text('کاری از مدرسه پسرانه آرسام', style: TextStyle(fontSize: 18)),
                const SizedBox(height: 12),
                const Text('نسخه 1.0.0'),
                const SizedBox(height: 18),
                const Text('ویژه آموزش صرف افعال عربی پایه‌های هفتم تا نهم', textAlign: TextAlign.center),
              ]),
            ),
          ),
        ),
      );
}
