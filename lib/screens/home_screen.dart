import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'chat_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  final String userName;
  const HomeScreen({super.key, required this.userName});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Map<String, dynamic>> _chats = [
    {'name': 'Sophie Martin', 'avatar': 'S', 'online': true, 'msg': 'Salut ! ça va ? 😊'},
    {'name': 'Lucas Bernard', 'avatar': 'L', 'online': true, 'msg': 'On se voit demain ?'},
    {'name': 'Emma Dubois', 'avatar': 'E', 'online': false, 'msg': 'Merci beaucoup 🔥'},
    {'name': 'Thomas Petit', 'avatar': 'T', 'online': true, 'msg': 'Photo 📷'},
    {'name': 'Chloé Robert', 'avatar': 'C', 'online': false, 'msg': 'Tu es libre ce soir ?'},
    {'name': 'Hugo Moreau', 'avatar': 'H', 'online': false, 'msg': 'Haha trop drôle 😂'},
  ];

  @override
  Widget build(BuildContext context) {
    final pages = [
      _buildChatsPage(),
      _buildDiscoverPage(),
      ProfileScreen(userName: widget.userName),
    ];
    return Scaffold(
      backgroundColor: AppColors.dark,
      body: pages[_currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.card,
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.4),
                blurRadius: 20,
                offset: const Offset(0, -5))
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (i) => setState(() => _currentIndex = i),
          backgroundColor: Colors.transparent,
          elevation: 0,
          selectedItemColor: AppColors.primary,
          unselectedItemColor: Colors.white54,
          items: const [
            BottomNavigationBarItem(
                icon: Icon(Icons.chat_bubble_rounded), label: 'Chats'),
            BottomNavigationBarItem(
                icon: Icon(Icons.explore_rounded), label: 'Découvrir'),
            BottomNavigationBarItem(
                icon: Icon(Icons.person_rounded), label: 'Profil'),
          ],
        ),
      ),
    );
  }

  Widget _buildChatsPage() {
    return SafeArea(
      child: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Salut, ${widget.userName} 👋',
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    const Text('Prêt à discuter ?',
                        style: TextStyle(color: Colors.white54, fontSize: 13)),
                  ],
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 15, 20, 10),
            child: Text('Messages',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold)),
          ),
          ..._chats.map((c) {
            return InkWell(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ChatScreen(
                    userName: c['name'] as String,
                    avatar: c['avatar'] as String,
                    isOnline: c['online'] as bool,
                  ),
                ),
              ),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Row(
                  children: [
                    Container(
                      width: 55,
                      height: 55,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                            colors: [AppColors.primary, AppColors.secondary]),
                      ),
                      child: Center(
                        child: Text(c['avatar'] as String,
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.bold)),
                      ),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(c['name'] as String,
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600)),
                          const SizedBox(height: 4),
                          Text(c['msg'] as String,
                              style: const TextStyle(
                                  color: Colors.white54, fontSize: 13),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis),
                        ],
                      ),
                    ),
                    const Icon(Icons.done_all_rounded,
                        color: AppColors.primary, size: 18),
                  ],
                ),
              ),
            );
          }).toList(),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildDiscoverPage() {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text('Découvrir',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          Container(
            height: 180,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                  colors: [AppColors.pink, AppColors.accent]),
              borderRadius: BorderRadius.circular(20),
            ),
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Icon(Icons.auto_awesome, color: Colors.white, size: 40),
                const Text('Nouveaux amis\nà découvrir !',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold)),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: AppColors.pink),
                  child: const Text('Explorer'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
