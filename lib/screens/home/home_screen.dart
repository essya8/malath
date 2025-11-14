import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
  ));
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Malath',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Inter',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF66CDAA),
          primary: const Color(0xFF66CDAA),
          secondary: const Color(0xFF7E57C2),
          surface: Colors.white,
          background: const Color(0xFFF8FFFB),
        ),
        scaffoldBackgroundColor: const Color(0xFFF5FFFC),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: false,
        ),
      ),
      home: const MainScaffold(),
    );
  }
}

class MainScaffold extends StatefulWidget {
  const MainScaffold({super.key});

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  int _selectedIndex = 0;

  static const List<Widget> _pages = [
    HomePage(),
    VoiceRoomsPage(),
    NotificationsPage(),
    MessagesPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: _pages[_selectedIndex],
      floatingActionButton: FloatingActionButton(
        elevation: 12,
        backgroundColor: const Color(0xFF66CDAA),
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CreatePostPage())),
        child: const Icon(Icons.add_rounded, size: 32, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: Container(
        margin: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(40),
          color: Colors.white,
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 30, offset: const Offset(0, 10)),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(40),
          child: BottomAppBar(
            shape: const CircularNotchedRectangle(),
            notchMargin: 12,
            color: Colors.white,
            elevation: 0,
            child: SizedBox(
              height: 70,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _navItem(Icons.home_rounded, 0),
                  _navItem(Icons.mic_rounded, 1),
                  const SizedBox(width: 50),
                  _navItem(Icons.notifications_rounded, 2),
                  _navItem(Icons.chat_bubble_rounded, 3),
                  _navItem(Icons.person_rounded, 4),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _navItem(IconData icon, int index) {
    bool isActive = _selectedIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedIndex = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 28,
              color: isActive ? const Color(0xFF66CDAA) : Colors.grey.shade500,
            ),
            if (isActive)
              Container(
                margin: const EdgeInsets.only(top: 6),
                height: 4,
                width: 4,
                decoration: const BoxDecoration(
                  color: Color(0xFF66CDAA),
                  shape: BoxShape.circle,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ======================== PAGES ========================

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Text("Good evening,", style: TextStyle(fontSize: 18, color: Colors.grey[700])),
              const SizedBox(height: 8),
              const Text(
                "How are you feeling\ntoday?",
                style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold, height: 1.2),
              ),
              const SizedBox(height: 40),

              _sectionTitle("Live Voice Rooms"),
              const SizedBox(height: 20),
              _voiceRoomsGrid(),

              const SizedBox(height: 40),
              _sectionTitle("Community Feed"),
              const SizedBox(height: 20),
              _communityPost(
                name: "Sarah",
                time: "2h ago",
                content: "Breathing exercises saved my day again. Grateful for this space.",
                likes: 28,
              ),
              const SizedBox(height: 16),
              _communityPost(
                name: "Alex",
                time: "5h ago",
                content: "Finally opened up in a voice room. Felt so light after.",
                likes: 19,
              ),
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) => Text(title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold));

  Widget _voiceRoomsGrid() {
    final rooms = [
      {"title": "Anxiety\nSupport", "listeners": 42, "color": const Color(0xFF66CDAA)},
      {"title": "Mindfulness\nCircle", "listeners": 31, "color": const Color(0xFFAB47BC)},
      {"title": "Self-Love\nSpace", "listeners": 27, "color": const Color(0xFFEC407A)},
      {"title": "Grief\nHealing", "listeners": 15, "color": const Color(0xFFFF8A65)},
    ];

    return SizedBox(
      height: 180,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: rooms.length,
        itemBuilder: (ctx, i) {
          final r = rooms[i];
          return Container(
            width: 110,
            margin: const EdgeInsets.only(right: 20),
            child: Column(
              children: [
                Container(
                  width: 90,
                  height: 90,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: r["color"] as Color,
                    boxShadow: [BoxShadow(color: (r["color"] as Color).withOpacity(0.4), blurRadius: 16, offset: const Offset(0, 8))],
                  ),
                  child: const Icon(Icons.mic_rounded, size: 40, color: Colors.white),
                ),
                const SizedBox(height: 12),
                Text(r["title"] as String, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text("${r["listeners"]} listening", style: TextStyle(fontSize: 10, color: Colors.grey[600])),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _communityPost({required String name, required String time, required String content, required int likes}) {
    return Card(
      elevation: 8,
      shadowColor: Colors.black.withOpacity(0.08),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(radius: 22, backgroundColor: const Color(0xFF66CDAA).withOpacity(0.2), child: Text(name[0], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18))),
                const SizedBox(width: 12),
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(name, style: const TextStyle(fontWeight: FontWeight.bold)), Text(time, style: TextStyle(color: Colors.grey[600], fontSize: 12))]),
                const Spacer(),
                Chip(label: const Text("Anonymous", style: TextStyle(fontSize: 10)), backgroundColor: Colors.grey[100]),
              ],
            ),
            const SizedBox(height: 16),
            Text(content, style: const TextStyle(fontSize: 15.5, height: 1.6)),
            const SizedBox(height: 16),
            Row(children: [const Icon(Icons.favorite_border_rounded, color: Color(0xFF66CDAA)), const SizedBox(width: 8), Text("$likes", style: const TextStyle(fontWeight: FontWeight.w600))]),
          ],
        ),
      ),
    );
  }
}

class VoiceRoomsPage extends StatelessWidget { const VoiceRoomsPage({super.key}); @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text("Voice Rooms")), body: const Center(child: Text("Live voice rooms coming soon", style: TextStyle(fontSize: 18)))); }
class NotificationsPage extends StatelessWidget { const NotificationsPage({super.key}); @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text("Notifications")), body: const Center(child: Text("Your notifications", style: TextStyle(fontSize: 18)))); }
class MessagesPage extends StatelessWidget { const MessagesPage({super.key}); @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text("Messages")), body: const Center(child: Text("Private support chats", style: TextStyle(fontSize: 18)))); }
class ProfilePage extends StatelessWidget { const ProfilePage({super.key}); @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text("Profile")), body: const Center(child: Text("Your journey & settings", style: TextStyle(fontSize: 18)))); }

class CreatePostPage extends StatelessWidget {
  const CreatePostPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Share Your Thoughts")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            TextField(
              maxLines: 8,
              decoration: InputDecoration(
                hintText: "What's on your mind today?",
                filled: true,
                fillColor: Colors.grey[50],
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: BorderSide.none),
                contentPadding: const EdgeInsets.all(20),
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF66CDAA),
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                ),
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Posted anonymously!")));
                },
                child: const Text("Post", style: TextStyle(fontSize: 18, color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}