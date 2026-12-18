
import 'package:flutter/material.dart';

void main() {
  runApp(const PhilosophyAcademy());
}

const gold = Color(0xFFD6B36A);
const bg = Color(0xFF101010);
const surface = Color(0xFF1C1B19);

class Book {
  final String arTitle, enTitle, arAuthor, enAuthor, category;
  const Book(this.arTitle, this.enTitle, this.arAuthor, this.enAuthor, this.category);
}

const books = [
  Book('الجمهورية', 'The Republic', 'أفلاطون', 'Plato', 'Greek'),
  Book('تهافت الفلاسفة', 'The Incoherence of the Philosophers', 'الغزالي', 'Al-Ghazali', 'Islamic'),
  Book('تأملات في الفلسفة الأولى', 'Meditations on First Philosophy', 'ديكارت', 'Descartes', 'Modern'),
  Book('الأخلاق', 'Nicomachean Ethics', 'أرسطو', 'Aristotle', 'Greek'),
  Book('آراء أهل المدينة الفاضلة', 'The Virtuous City', 'الفارابي', 'Al-Farabi', 'Islamic'),
];

class PhilosophyAcademy extends StatefulWidget {
  const PhilosophyAcademy({super.key});

  @override
  State<PhilosophyAcademy> createState() => _PhilosophyAcademyState();
}

class _PhilosophyAcademyState extends State<PhilosophyAcademy> {
  bool english = false;
  int page = 0;
  final List<Book> favorites = [];

  String t(String ar, String en) => english ? en : ar;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Philosophy Academy',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bg,
        colorScheme: const ColorScheme.dark(
          primary: gold,
          surface: surface,
        ),
      ),
      home: Directionality(
        textDirection: english ? TextDirection.ltr : TextDirection.rtl,
        child: Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 12, 18, 8),
                  child: Row(
                    children: [
                      const Icon(Icons.auto_stories, color: gold, size: 28),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          t('أكاديمية الفلسفة', 'Philosophy Academy'),
                          style: const TextStyle(
                            color: gold,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      OutlinedButton(
                        onPressed: () => setState(() => english = !english),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: gold,
                          side: const BorderSide(color: gold),
                        ),
                        child: Text(english ? 'العربية' : 'English'),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: IndexedStack(
                    index: page,
                    children: [
                      homePage(),
                      libraryPage(),
                      philosophersPage(),
                      favoritesPage(),
                    ],
                  ),
                ),
              ],
            ),
          ),
          bottomNavigationBar: NavigationBar(
            backgroundColor: const Color(0xFF181715),
            indicatorColor: gold.withOpacity(0.15),
            selectedIndex: page,
            onDestinationSelected: (i) => setState(() => page = i),
            destinations: [
              NavigationDestination(
                icon: const Icon(Icons.home_outlined),
                selectedIcon: const Icon(Icons.home, color: gold),
                label: t('الرئيسية', 'Home'),
              ),
              NavigationDestination(
                icon: const Icon(Icons.menu_book_outlined),
                selectedIcon: const Icon(Icons.menu_book, color: gold),
                label: t('المكتبة', 'Library'),
              ),
              NavigationDestination(
                icon: const Icon(Icons.account_balance_outlined),
                selectedIcon: const Icon(Icons.account_balance, color: gold),
                label: t('الفلاسفة', 'Philosophers'),
              ),
              NavigationDestination(
                icon: const Icon(Icons.bookmark_border),
                selectedIcon: const Icon(Icons.bookmark, color: gold),
                label: t('مكتبتي', 'My Library'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget heading(String ar, String en) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14, top: 24),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: Text(
          t(ar, en),
          style: const TextStyle(
            color: gold,
            fontSize: 19,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget homePage() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Container(
          height: 210,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: gold.withOpacity(0.5)),
            gradient: const LinearGradient(
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
              colors: [Color(0xFF393020), Color(0xFF171512), bg],
            ),
          ),
          child: Stack(
            children: [
              const Align(
                alignment: Alignment.bottomLeft,
                child: Icon(
                  Icons.account_balance,
                  size: 110,
                  color: Color(0x33D6B36A),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    t('مرحباً بك في عالم الفكر', 'Welcome to the World of Thought'),
                    style: const TextStyle(
                      color: gold,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    t(
                      'رحلة بين أعظم العقول والأفكار\nالتي غيّرت تاريخ البشرية.',
                      'Explore the greatest minds and ideas\nthat shaped human history.',
                    ),
                    style: const TextStyle(
                      color: Colors.white70,
                      height: 1.8,
                    ),
                  ),
                  const Spacer(),
                  ElevatedButton(
                    onPressed: () => setState(() => page = 1),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: gold,
                      foregroundColor: Colors.black,
                    ),
                    child: Text(t('اكتشف المكتبة', 'Explore Library')),
                  ),
                ],
              ),
            ],
          ),
        ),
        heading('استكشف الفلسفة', 'Explore Philosophy'),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            category('الفلسفة الإسلامية', 'Islamic Philosophy', Icons.mosque),
            category('الفلسفة اليونانية', 'Greek Philosophy', Icons.account_balance),
            category('الفلسفة الحديثة', 'Modern Philosophy', Icons.psychology),
            category('الأخلاق', 'Ethics', Icons.balance),
          ],
        ),
        heading('كتب مختارة', 'Featured Books'),
        ...books.take(3).map(bookTile),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: gold.withOpacity(0.3)),
          ),
          child: Column(
            children: [
              const Icon(Icons.format_quote, color: gold, size: 30),
              const SizedBox(height: 10),
              Text(
                t(
                  'الحياة التي لا تُفحص لا تستحق أن تُعاش.',
                  'The unexamined life is not worth living.',
                ),
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16, height: 1.8),
              ),
              const SizedBox(height: 8),
              const Text('Socrates | سقراط',
                  style: TextStyle(color: gold)),
            ],
          ),
        ),
      ],
    );
  }

  Widget category(String ar, String en, IconData icon) {
    return SizedBox(
      width: 155,
      height: 85,
      child: Container(
        decoration: BoxDecoration(
          color: surface,
          borderRadius: BorderRadius.circular(13),
          border: Border.all(color: gold.withOpacity(0.25)),
        ),
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: gold, size: 25),
            const SizedBox(height: 7),
            Text(
              t(ar, en),
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  Widget bookTile(Book book) {
    final isFavorite = favorites.contains(book);
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(13),
      ),
      child: ListTile(
        leading: Container(
          width: 48,
          height: 58,
          decoration: BoxDecoration(
            color: const Color(0xFF30291D),
            borderRadius: BorderRadius.circular(7),
          ),
          child: const Icon(Icons.menu_book, color: gold),
        ),
        title: Text(
          t(book.arTitle, book.enTitle),
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(t(book.arAuthor, book.enAuthor)),
        trailing: IconButton(
          onPressed: () {
            setState(() {
              if (isFavorite) {
                favorites.remove(book);
              } else {
                favorites.add(book);
              }
            });
          },
          icon: Icon(
            isFavorite ? Icons.bookmark : Icons.bookmark_border,
            color: gold,
          ),
        ),
      ),
    );
  }

  Widget libraryPage() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          t('المكتبة الفلسفية', 'Philosophy Library'),
          style: const TextStyle(color: gold, fontSize: 24),
        ),
        const SizedBox(height: 8),
        Text(t('اكتشف الكتب والأفكار', 'Discover books and ideas')),
        const SizedBox(height: 20),
        ...books.map(bookTile),
      ],
    );
  }

  Widget philosophersPage() {
    final people = [
      ['أفلاطون', 'Plato', 'اليونان', 'Greece'],
      ['أرسطو', 'Aristotle', 'اليونان', 'Greece'],
      ['ابن سينا', 'Avicenna', 'الفلسفة الإسلامية', 'Islamic Philosophy'],
      ['ابن رشد', 'Averroes', 'الفلسفة الإسلامية', 'Islamic Philosophy'],
      ['ديكارت', 'Descartes', 'الفلسفة الحديثة', 'Modern Philosophy'],
      ['نيتشه', 'Nietzsche', 'الفلسفة الحديثة', 'Modern Philosophy'],
    ];

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          t('أعلام الفلسفة', 'Great Philosophers'),
          style: const TextStyle(color: gold, fontSize: 24),
        ),
        const SizedBox(height: 18),
        ...people.map((p) => Container(
          margin: const EdgeInsets.only(bottom: 10),
          decoration: BoxDecoration(
            color: surface,
            borderRadius: BorderRadius.circular(12),
          ),
          child: ListTile(
            leading: const CircleAvatar(
              backgroundColor: Color(0xFF30291D),
              child: Icon(Icons.person, color: gold),
            ),
            title: Text(t(p[0], p[1])),
            subtitle: Text(t(p[2], p[3])),
          ),
        )),
      ],
    );
  }

  Widget favoritesPage() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          t('كتبي المفضلة', 'My Favorites'),
          style: const TextStyle(color: gold, fontSize: 24),
        ),
        const SizedBox(height: 18),
        if (favorites.isEmpty)
          Center(
            child: Padding(
              padding: const EdgeInsets.only(top: 80),
              child: Column(
                children: [
                  const Icon(Icons.bookmark_border, color: gold, size: 55),
                  const SizedBox(height: 15),
                  Text(t('لا توجد كتب محفوظة بعد', 'No saved books yet')),
                ],
              ),
            ),
          )
        else
          ...favorites.map(bookTile),
      ],
    );
  }
}