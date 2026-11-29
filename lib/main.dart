import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';

void main() => runApp(const SarfAmoozApp());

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
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF3657A7)),
        scaffoldBackgroundColor: const Color(0xFFF4F5FB),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF263F80),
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
      _MenuItem('تمرین چهارگزینه‌ای جدول', 'تکمیل خانه‌های جدول و دریافت امتیاز', Icons.grid_on,
          () => _go(context, const TablePracticePage())),
      _MenuItem('تمرین', 'تمرین ضمیر، زمان و تبدیل فعل', Icons.edit_note,
          () => _go(context, const PracticePage())),
      _MenuItem('آزمون', 'سؤال تصادفی و زمان‌دار', Icons.timer_outlined,
          () => _go(context, const ExamPage())),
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
          ],
        ),
        body: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF293F82), Color(0xFF5878C8), Color(0xFF8A6FC0)],
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Column(
                      children: [
                        Icon(Icons.menu_book_rounded, color: Colors.white, size: 46),
                        SizedBox(height: 8),
                        Text('آموزش صرف افعال عربی', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                        SizedBox(height: 6),
                        Text('ویژه پایه‌های هفتم، هشتم و نهم', style: TextStyle(color: Colors.white, fontSize: 15)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  ...items.map((item) => Card(
                        elevation: 1,
                        margin: const EdgeInsets.only(bottom: 9),
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
                          leading: CircleAvatar(
                            backgroundColor: const Color(0xFFE1F2EF),
                            child: Icon(item.icon, color: const Color(0xFF3657A7)),
                          ),
                          title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                          subtitle: Text(item.subtitle),
                          trailing: const Icon(Icons.chevron_left),
                          onTap: item.onTap,
                        ),
                      )),
                ],
              ),
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 10),
              color: const Color(0xFFECEBFA),
              child: const Column(
                children: [
                  Text('HAKnet', style: TextStyle(color: Color(0xFF3657A7), fontSize: 19, fontWeight: FontWeight.bold)),
                  SizedBox(height: 2),
                  Text('نسخه 1.0.0', style: TextStyle(color: Colors.black54, fontSize: 12)),
                ],
              ),
            ),
          ],
        ),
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
    'وحده متکلم', 'مع‌الغیر متکلم',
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
                ? [const Color(0xFF5C39B5), const Color(0xFF9B72E8)]
                : [const Color(0xFF1267C5), const Color(0xFF54A7F5)]),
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
              headingRowColor: WidgetStateProperty.all(const Color(0xFFE9E5F4)),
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
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF3657A7))),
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
            if (message.isNotEmpty) Padding(padding: const EdgeInsets.symmetric(vertical: 10), child: Text(message, textAlign: TextAlign.center, style: const TextStyle(color: Colors.indigo, fontWeight: FontWeight.bold))),
            if (result != null) ...[
              _ConjugationTable(set: result!, valueType: VerbValueType.past),
              const SizedBox(height: 12),
              _ConjugationTable(set: result!, valueType: VerbValueType.present),
              const SizedBox(height: 12),
              _ConjugationTable(set: result!, valueType: VerbValueType.future),
              const SizedBox(height: 12),
              _AmrTable(set: result!),
              const SizedBox(height: 12),
              FilledButton.icon(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => TablePracticePage(customSet: result!))),
                icon: const Icon(Icons.quiz),
                label: const Text('تمرین چهارگزینه‌ای با همین فعل'),
              ),
            ],
          ]),
        ),
      );
}

class TablePracticePage extends StatefulWidget {
  final VerbSet? customSet;
  const TablePracticePage({super.key, this.customSet});
  @override
  State<TablePracticePage> createState() => _TablePracticePageState();
}

class _TablePracticePageState extends State<TablePracticePage>
    with SingleTickerProviderStateMixin {
  final math.Random _random = math.Random();
  late VerbSet _set;
  bool _mazi = true;
  int _index = 0;
  int _score = 0;
  String? _selected;
  bool _checked = false;
  late List<String> _options;
  final Map<int, String> _filled = {};
  late AnimationController _blinkController;

  String _verbAt(int row) =>
      _mazi ? _set.rows[row].past : _set.rows[row].present;

  @override
  void initState() {
    super.initState();
    _set = widget.customSet ?? VerbSet.defaultSet;
    _blinkController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 550),
      lowerBound: 0.25,
      upperBound: 1,
    )..repeat(reverse: true);
    _prepareOptions();
  }

  void _prepareOptions() {
    final correct = _verbAt(_index);
    final pool = _set.rows.map((row) => _mazi ? row.past : row.present).toSet().toList()
      ..remove(correct)
      ..shuffle(_random);
    _options = [correct, ...pool.take(3)]..shuffle(_random);
  }

  void _changeTense(bool mazi) {
    setState(() {
      _mazi = mazi;
      _index = 0;
      _score = 0;
      _selected = null;
      _checked = false;
      _filled.clear();
      _prepareOptions();
    });
  }

  void _checkAnswer() {
    if (_selected == null || _checked) return;
    final correct = _verbAt(_index);
    if (_selected == correct) {
      _score++;
    } else {
      AppStats.mistakes.add(
        'جدول ${_mazi ? 'ماضی' : 'مضارع'}: ${_set.rows[_index].fullName}',
      );
    }
    AppStats.answered++;
    setState(() {
      _filled[_index] = correct;
      _checked = true;
    });
  }

  void _next() {
    if (!_checked) return;
    if (_index == 13) {
      AppStats.correct += _score;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => ResultPage(score: _score, total: 14),
        ),
      );
      return;
    }
    setState(() {
      _index++;
      _selected = null;
      _checked = false;
      _prepareOptions();
    });
  }

  Widget _activeBlank() {
    return AnimatedBuilder(
      animation: _blinkController,
      builder: (context, child) => Opacity(
        opacity: _checked ? 1 : _blinkController.value,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
          decoration: BoxDecoration(
            color: const Color(0xFFFFF2A8),
            border: Border.all(color: const Color(0xFFE49B00), width: 2),
            borderRadius: BorderRadius.circular(7),
          ),
          child: child,
        ),
      ),
      child: Text(
        _checked ? _verbAt(_index) : 'جای خالی',
        style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _tablePreview() {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          headingRowColor: WidgetStateProperty.all(const Color(0xFFE4DDF7)),
          columns: const [
            DataColumn(label: Text('تقسیم‌بندی')),
            DataColumn(label: Text('نام کامل صیغه')),
            DataColumn(label: Text('ضمیر')),
            DataColumn(label: Text('فعل')),
          ],
          rows: List.generate(14, (i) {
            final row = _set.rows[i];
            final color = row.group == 'غایب'
                ? blue
                : row.group == 'مخاطب'
                    ? green
                    : pink;
            final isCurrent = i == _index && !_checked;
            final shownVerb = _filled[i];
            return DataRow(
              color: WidgetStateProperty.all(color.withOpacity(.55)),
              cells: [
                DataCell(Text(row.group)),
                DataCell(Text(row.fullName)),
                DataCell(Text(row.pronoun, style: const TextStyle(fontWeight: FontWeight.bold))),
                DataCell(
                  isCurrent
                      ? _activeBlank()
                      : Text(
                          shownVerb ?? '................',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: shownVerb == null ? Colors.black38 : Colors.black,
                          ),
                        ),
                ),
              ],
            );
          }),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _blinkController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final row = _set.rows[_index];
    final correct = _verbAt(_index);
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('تمرین تکمیل جدول')),
        body: ListView(
          padding: const EdgeInsets.all(12),
          children: [
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: true, label: Text('ماضی')),
                ButtonSegment(value: false, label: Text('مضارع')),
              ],
              selected: {_mazi},
              onSelectionChanged: (value) => _changeTense(value.first),
            ),
            const SizedBox(height: 10),
            LinearProgressIndicator(
              value: (_index + (_checked ? 1 : 0)) / 14,
              minHeight: 8,
            ),
            const SizedBox(height: 8),
            Text(
              'خانه ${_index + 1} از ۱۴     امتیاز: $_score',
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            _tablePreview(),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      'فعل مناسب برای «${row.pronoun}» کدام است؟',
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      row.fullName,
                      style: const TextStyle(color: Colors.black54),
                    ),
                    const SizedBox(height: 12),
                    ..._options.map((option) {
                      final isSelected = _selected == option;
                      final isCorrect = option == correct;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            minimumSize: const Size.fromHeight(48),
                            backgroundColor: _checked && isCorrect
                                ? const Color(0xFFDDF3E4)
                                : _checked && isSelected
                                    ? const Color(0xFFFFE0E0)
                                    : Colors.white,
                          ),
                          onPressed: _checked
                              ? null
                              : () => setState(() => _selected = option),
                          child: Text(option, style: const TextStyle(fontSize: 21)),
                        ),
                      );
                    }),
                    if (_checked)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Text(
                          _selected == correct
                              ? 'آفرین! پاسخ درست است.'
                              : 'پاسخ درست: $correct',
                          style: TextStyle(
                            color: _selected == correct
                                ? Colors.green.shade800
                                : Colors.red.shade700,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    if (!_checked)
                      FilledButton(
                        onPressed: _selected == null ? null : _checkAnswer,
                        child: const Text('تأیید پاسخ'),
                      )
                    else
                      FilledButton(
                        onPressed: _next,
                        child: Text(_index == 13 ? 'مشاهده امتیاز نهایی' : 'خانه بعدی'),
                      ),
                  ],
                ),
              ),
            ),
          ],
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

class PracticePage extends StatefulWidget {
  const PracticePage({super.key});
  @override
  State<PracticePage> createState() => _PracticePageState();
}

class _PracticePageState extends State<PracticePage> {
  int index = 0;
  int score = 0;
  String? selected;
  final questions = const [
    _Question('ذَهَبَ مربوط به کدام زمان است؟', ['ماضی', 'مضارع', 'امر'], 'ماضی'),
    _Question('معنی «يَذْهَبُ» چیست؟', ['رفت', 'می‌رود', 'برو'], 'می‌رود'),
    _Question('«اِذْهَبْ» چه نوع فعلی است؟', ['ماضی', 'نهی', 'امر'], 'امر'),
    _Question('«لا تَذْهَبْ» چه معنایی دارد؟', ['برو', 'نمی‌رود', 'نرو'], 'نرو'),
  ];

  @override
  Widget build(BuildContext context) {
    final q = questions[index];
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('تمرین')),
        body: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text('سؤال ${index + 1} از ${questions.length}  |  امتیاز: $score'),
            const SizedBox(height: 20),
            Text(q.text, style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            ...q.options.map((o) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: OutlinedButton(
                    onPressed: selected == null
                        ? () => setState(() {
                              selected = o;
                              if (o == q.answer) {
                                score++;
                              } else {
                                AppStats.mistakes.add(q.text);
                              }
                              AppStats.answered++;
                            })
                        : null,
                    child: Text(o),
                  ),
                )),
            if (selected != null)
              Text(selected == q.answer ? 'آفرین! پاسخ درست است.' : 'پاسخ درست: ${q.answer}', style: TextStyle(color: selected == q.answer ? Colors.green : Colors.red, fontWeight: FontWeight.bold)),
            const Spacer(),
            FilledButton(
              onPressed: selected == null
                  ? null
                  : () {
                      if (index == questions.length - 1) {
                        AppStats.correct += score;
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => ResultPage(score: score, total: questions.length)));
                      } else {
                        setState(() {
                          index++;
                          selected = null;
                        });
                      }
                    },
              child: Text(index == questions.length - 1 ? 'پایان تمرین' : 'سؤال بعدی'),
            ),
          ]),
        ),
      ),
    );
  }
}

class ExamPage extends StatefulWidget {
  const ExamPage({super.key});
  @override
  State<ExamPage> createState() => _ExamPageState();
}

class _ExamPageState extends State<ExamPage> {
  int seconds = 60;
  int index = 0;
  int score = 0;
  String? selected;
  Timer? timer;
  final questions = const [
    _Question('«ذَهَبَ» چه زمانی است؟', ['ماضی', 'مضارع', 'امر'], 'ماضی'),
    _Question('«تَذْهَبِينَ» برای کدام ضمیر است؟', ['أَنْتَ', 'أَنْتِ', 'هِيَ'], 'أَنْتِ'),
    _Question('امر فعل ذهب برای «أَنْتَ» چیست؟', ['ذَهَبَ', 'اِذْهَبْ', 'يَذْهَبُ'], 'اِذْهَبْ'),
    _Question('«نَذْهَبُ» برای کدام ضمیر است؟', ['أَنا', 'نَحْنُ', 'هُمْ'], 'نَحْنُ'),
  ];

  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return;
      if (seconds <= 1) {
        t.cancel();
        finish();
      } else {
        setState(() => seconds--);
      }
    });
  }

  void finish() {
    timer?.cancel();
    AppStats.exams++;
    AppStats.correct += score;
    AppStats.answered += index + (selected == null ? 0 : 1);
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => ResultPage(score: score, total: questions.length)));
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final q = questions[index];
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('آزمون زمان‌دار'), actions: [Padding(padding: const EdgeInsets.all(14), child: Text('$seconds ثانیه'))]),
        body: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text('سؤال ${index + 1} از ${questions.length}'),
            const SizedBox(height: 20),
            Text(q.text, style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            ...q.options.map((o) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: OutlinedButton(
                    onPressed: selected == null
                        ? () => setState(() {
                              selected = o;
                              if (o == q.answer) {
                                score++;
                              } else {
                                AppStats.mistakes.add(q.text);
                              }
                            })
                        : null,
                    child: Text(o),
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
              child: Text(index == questions.length - 1 ? 'ثبت نتیجه' : 'بعدی'),
            ),
          ]),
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
                const Icon(Icons.menu_book, size: 76, color: Color(0xFF3657A7)),
                const SizedBox(height: 18),
                const Text('صرف‌آموز عربی', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
                const SizedBox(height: 20),
                const Text('HAKnet', style: TextStyle(fontSize: 27, color: Color(0xFF3657A7), fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                const Text('سازنده: عبدالهی خسروشاهی', style: TextStyle(fontSize: 18)),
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
