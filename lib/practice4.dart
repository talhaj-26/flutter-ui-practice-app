import 'package:material_ui/material_ui.dart';

import 'package:project01/page_1.dart';
import 'package:project01/page_2.dart';
import 'package:project01/page_3.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App Design',
      debugShowCheckedModeBanner: false,
      home: const BottomNavigation(),
      theme: ThemeData(primarySwatch: Colors.blue),
    );
  }
}

class AppBarEx01 extends StatelessWidget {
  const AppBarEx01({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 7, 97, 121),
      appBar: AppBar(
        title: const Text(
          'App Design',
          style: TextStyle(
            color: Color.fromARGB(255, 255, 255, 255),
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 20, 169, 238),
        centerTitle: true,
      ),
      body: Center(
        child: Text(
          'Hello, Developer!',
          style: TextStyle(
            color: Color.fromARGB(255, 24, 160, 0),
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class LeadingAppBar extends StatelessWidget {
  const LeadingAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'App Design',
          style: TextStyle(
            color: Color.fromARGB(255, 255, 255, 255),
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {
            debugPrint('Menu button pressed');

            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Menu button pressed'),
                duration: Duration(seconds: 3),
              ),
            );
            // Handle menu button press
          },
        ),
        backgroundColor: const Color.fromARGB(255, 20, 169, 238),
        centerTitle: true,
      ),
      body: Center(
        child: Text(
          'Hello, Developer!',
          style: TextStyle(
            color: Color.fromARGB(255, 0, 30, 255),
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class ActionAppBar extends StatelessWidget {
  const ActionAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 214, 83, 1),
      appBar: AppBar(
        title: const Text(
          'App Design',
          style: TextStyle(
            color: Color.fromARGB(255, 255, 255, 255),
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              debugPrint('Search button pressed');

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Search button pressed'),
                  duration: Duration(seconds: 3),
                ),
              );
              // Handle search button press
            },
          ),

          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {
              debugPrint('Notifications button pressed');

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Notifications button pressed'),
                  duration: Duration(seconds: 3),
                ),
              );
              // Handle notifications button press
            },
          ),

          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              debugPrint('Settings button pressed');

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Settings button pressed'),
                  duration: Duration(seconds: 3),
                ),
              );
              // Handle settings button press
            },
          ),
        ],

        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {
            debugPrint('Menu button pressed');

            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Menu button pressed'),
                duration: Duration(seconds: 3),
              ),
            );
            // Handle menu button press
          },
        ),
        backgroundColor: const Color.fromARGB(255, 242, 132, 53),
        centerTitle: true,
      ),
      body: Center(
        child: Text(
          'Hello, Developer!',
          style: TextStyle(
            color: Color.fromARGB(255, 255, 255, 255),
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class LogoAppBar extends StatelessWidget {
  const LogoAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 214, 83, 1),
      appBar: AppBar(
        title: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              const FlutterLogo(size: 40),
              const SizedBox(width: 10),
              const Text('Flutter Academy'),
              IconButton(onPressed: () {}, icon: const Icon(Icons.info)),
              IconButton(onPressed: () {}, icon: const Icon(Icons.settings)),
              IconButton(onPressed: () {}, icon: const Icon(Icons.logout)),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.account_circle),
              ),
            ],
          ),
        ),
      ),

      body: const Center(
        child: Text(
          'Hello, Developer!',
          style: TextStyle(
            color: Color.fromARGB(255, 255, 255, 255),
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class LogoAppBarWithImage extends StatelessWidget {
  const LogoAppBarWithImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 214, 83, 1),
      appBar: AppBar(
        title: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              Image.asset('assets/images/Male 2.jpg', width: 40, height: 40),
              Image.asset('assets/images/Female 3.jpg', width: 40, height: 40),
              Image.asset('assets/images/Male 7.jpg', width: 40, height: 40),
              const FlutterLogo(size: 40),
              const SizedBox(width: 10),
              const Text('Flutter Academy'),
              IconButton(onPressed: () {}, icon: const Icon(Icons.info)),
              IconButton(onPressed: () {}, icon: const Icon(Icons.settings)),
              IconButton(onPressed: () {}, icon: const Icon(Icons.logout)),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.account_circle),
              ),
            ],
          ),
        ),
      ),

      body: const Center(
        child: Text(
          'Hello, Developer!',
          style: TextStyle(
            color: Color.fromARGB(255, 255, 255, 255),
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class PopupMenuExample extends StatelessWidget {
  const PopupMenuExample({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: const Color.fromARGB(255, 214, 83, 1),

        appBar: AppBar(
          title: const Text('Popup Example'),

          actions: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: ClipOval(
                child: Image.asset(
                  'assets/images/Male 2.jpg',
                  width: 40,
                  height: 40,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            PopupMenuButton<String>(
              onSelected: (String value) {
                debugPrint('Selected: $value');

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Selected: $value'),
                    duration: const Duration(seconds: 3),
                  ),
                );
              },

              itemBuilder: (BuildContext context) {
                return const [
                  PopupMenuItem<String>(
                    value: 'Profile',
                    child: Text('Profile'),
                  ),
                  PopupMenuItem<String>(
                    value: 'Settings',
                    child: Text('Settings'),
                  ),
                  PopupMenuItem<String>(value: 'Logout', child: Text('Logout')),
                ];
              },
            ),
          ],

          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.home), text: 'Home'),
              Tab(icon: Icon(Icons.search), text: 'Search'),
              Tab(icon: Icon(Icons.notifications), text: 'Notifications'),
              Tab(icon: Icon(Icons.settings), text: 'Settings'),
            ],
          ),
        ),

        body: const TabBarView(
          children: [
            ColoredBox(
              color: Color.fromARGB(255, 20, 169, 238),
              child: Center(
                child: Text(
                  'Home Page',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(255, 255, 255, 255),
                  ),
                ),
              ),
            ),
            ColoredBox(
              color: Color.fromARGB(255, 242, 132, 53),
              child: Center(
                child: Text(
                  'Search Page',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(255, 255, 255, 255),
                  ),
                ),
              ),
            ),
            ColoredBox(
              color: Color.fromARGB(255, 7, 97, 121),
              child: Center(
                child: Text(
                  'Notifications Page',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(255, 255, 255, 255),
                  ),
                ),
              ),
            ),
            ColoredBox(
              color: Color.fromARGB(255, 214, 83, 1),
              child: Center(
                child: Text(
                  'Settings Page',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(255, 255, 255, 255),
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

class TabBarExample extends StatelessWidget {
  const TabBarExample({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Tab Bar Example'),
          centerTitle: true,
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.home), text: 'Page 1'),
              Tab(icon: Icon(Icons.search), text: 'Page 2'),
              Tab(icon: Icon(Icons.notifications), text: 'Page 3'),
            ],
          ),
        ),
        body: const TabBarView(children: [Page1(), Page2(), Page3()]),
      ),
    );
  }
}

class BottomNavigation extends StatefulWidget {
  const new({super.key});

  @override
  State<BottomNavigation> createState() => _BottomNavigationState();
}

class _BottomNavigationState extends State<BottomNavigation> {
  // ignore: unused_field
  var _currentState = 0;
  final pages = [const Page1(), const Page2(), const Page3()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentState,
        items: [
          BottomNavigationBarItem(
            backgroundColor: Color.fromARGB(255, 255, 115, 0),
            label: 'Message',
            icon: Icon(Icons.account_box_outlined),
          ),

          BottomNavigationBarItem(
            backgroundColor: Color.fromARGB(255, 255, 115, 0),
            label: 'Contact',
            icon: Icon(Icons.contact_emergency_outlined),
          ),

          BottomNavigationBarItem(
            backgroundColor: Color.fromARGB(255, 255, 115, 0),
            label: 'About',
            icon: Icon(Icons.info_outline_rounded),
          ),
        ],
        onTap: (index) {
          setState(() {
            _currentState = index;
          });
        },
      ),
      body: pages[_currentState],
    );
  }
}
