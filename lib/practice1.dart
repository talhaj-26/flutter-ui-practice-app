import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp2());
}

class MyApp2 extends StatelessWidget {
  const MyApp2({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Academy',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6750A4)),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const Color primaryColor = Color(0xFF292044);
  static const Color purpleColor = Color(0xFF7655D8);
  static const Color orangeColor = Color(0xFFFF8A45);
  static const Color backgroundColor = Color(0xFFF7F7FB);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      // APP BAR
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            Container(
              height: 42,
              width: 42,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [purpleColor, Color(0xFF9A78FF)],
                ),
                borderRadius: BorderRadius.circular(13),
              ),
              child: const Icon(
                Icons.school_rounded,
                color: Colors.white,
                size: 25,
              ),
            ),

            const SizedBox(width: 12),

            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Flutter Academy',
                  style: TextStyle(
                    color: primaryColor,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'LEARN • BUILD • GROW',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 9,
                    letterSpacing: 1.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ],
        ),

        actions: [
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('You have no new notifications')),
              );
            },
            icon: const Icon(
              Icons.notifications_none_rounded,
              color: primaryColor,
              size: 27,
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: CircleAvatar(
              radius: 19,
              backgroundColor: purpleColor.withAlpha(30),
              child: const Icon(Icons.person_rounded, color: purpleColor),
            ),
          ),
        ],
      ),

      // BODY
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 22, 20, 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // WELCOME SECTION
            const Text(
              'Hello, Developer! 👋\n01-12-2026',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: primaryColor,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Ready to continue your coding journey?',
              style: TextStyle(color: Color(0xFF858394), fontSize: 14),
            ),

            const SizedBox(height: 25),

            // LEARNING PROGRESS CARD
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF35255F),
                    Color(0xFF7252C9),
                    Color(0xFF9878ED),
                  ],
                ),
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: purpleColor.withAlpha(64),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'YOUR LEARNING JOURNEY',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.3,
                        ),
                      ),

                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withAlpha(46),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'Beginner',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  const Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '25%',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 38,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(width: 10),

                      Padding(
                        padding: EdgeInsets.only(bottom: 7),
                        child: Text(
                          'Completed',
                          style: TextStyle(color: Colors.white70, fontSize: 13),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: const LinearProgressIndicator(
                      value: 0.25,
                      minHeight: 9,
                      backgroundColor: Color(0xFFB9A9E7),
                      valueColor: AlwaysStoppedAnimation(Colors.white),
                    ),
                  ),

                  const SizedBox(height: 12),

                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '5 of 20 lessons completed',
                        style: TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                      Icon(
                        Icons.emoji_events_rounded,
                        color: Color(0xFFFFD76A),
                        size: 27,
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  const Text(
                    'Keep going! You are doing great.',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // CATEGORY SECTION
            _sectionHeader('Explore Categories', 'View All'),

            const SizedBox(height: 17),

            Row(
              children: [
                categoryCard(
                  'Dart',
                  Icons.code_rounded,
                  const Color(0xFF3985F7),
                ),

                const SizedBox(width: 12),

                categoryCard(
                  'Widgets',
                  Icons.widgets_rounded,
                  const Color(0xFFFF8A45),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                categoryCard(
                  'Layouts',
                  Icons.dashboard_customize_rounded,
                  const Color(0xFF21A67A),
                ),

                const SizedBox(width: 12),

                categoryCard(
                  'Registration',
                  Icons.app_registration_rounded,
                  const Color(0xFFE65B75),
                ),
              ],
            ),

            const SizedBox(height: 32),

            // LESSON SECTION
            _sectionHeader('Start Learning', 'See All'),

            const SizedBox(height: 17),

            lessonCard(
              '01',
              'Introduction to Flutter',
              'Learn the basics of Flutter',
              Icons.flutter_dash,
              const Color(0xFF3985F7),
            ),

            lessonCard(
              '02',
              'Dart Programming',
              'Master Dart fundamentals',
              Icons.code_rounded,
              const Color(0xFF21A67A),
            ),

            lessonCard(
              '03',
              'Flutter Widgets',
              'Understand Flutter widgets',
              Icons.widgets_rounded,
              const Color(0xFFFF8A45),
            ),

            lessonCard(
              '04',
              'Building Your First App',
              'Create your first mobile app',
              Icons.phone_android_rounded,
              const Color(0xFF9B69D9),
            ),

            lessonCard(
              '05',
              'Flutter Navigation',
              'Navigate between screens',
              Icons.navigation_rounded,
              const Color(0xFFE65B75),
            ),

            const SizedBox(height: 15),

            // MOTIVATION CARD
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF0E5),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.lightbulb_rounded,
                    color: Color(0xFFFF9B37),
                    size: 38,
                  ),

                  const SizedBox(width: 14),

                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Daily Motivation',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                            color: primaryColor,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          'Small steps every day lead to big results.',
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFF80766E),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      // BOTTOM NAVIGATION
      bottomNavigationBar: NavigationBar(
        backgroundColor: Colors.white,
        elevation: 0,
        height: 70,
        indicatorColor: purpleColor.withAlpha(30),
        selectedIndex: 0,

        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),

          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book_rounded),
            label: 'Courses',
          ),

          NavigationDestination(
            icon: Icon(Icons.bar_chart_outlined),
            selectedIcon: Icon(Icons.bar_chart_rounded),
            label: 'Progress',
          ),

          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  // SECTION HEADER
  Widget _sectionHeader(String title, String action) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.bold,
            color: primaryColor,
          ),
        ),

        TextButton(
          onPressed: () {},
          child: Text(
            action,
            style: const TextStyle(
              color: purpleColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  // CATEGORY CARD
  Widget categoryCard(String title, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFFEDEBF3)),
        ),
        child: Column(
          children: [
            Container(
              height: 55,
              width: 55,
              decoration: BoxDecoration(
                color: color.withAlpha(30),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, size: 29, color: color),
            ),

            const SizedBox(height: 12),

            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: primaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // LESSON CARD
  Widget lessonCard(
    String number,
    String title,
    String subtitle,
    IconData icon,
    Color color,
  ) {
    return Card(
      color: Colors.white,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(17),
        side: const BorderSide(color: Color(0xFFEDEBF3)),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),

        leading: Container(
          height: 48,
          width: 48,
          decoration: BoxDecoration(
            color: color.withAlpha(30),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(icon, color: color, size: 27),
        ),

        title: Text(
          title,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: primaryColor,
          ),
        ),

        subtitle: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Text(
            subtitle,
            style: const TextStyle(fontSize: 11, color: Color(0xFF858394)),
          ),
        ),

        trailing: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xFFF2EEFC),
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Icon(
            Icons.arrow_forward_ios_rounded,
            size: 15,
            color: purpleColor,
          ),
        ),

        onTap: () {},
      ),
    );
  }
}
