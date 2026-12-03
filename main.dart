import 'package:flutter/material.dart';
// استيراد (Import) شاشة (Screen) مشغل الصوت (Audio Player)
import 'audio_player_screen.dart'; 

void main() {
  runApp(const MahdiAlShiraziApp());
}

class MahdiAlShiraziApp extends StatelessWidget {
  const MahdiAlShiraziApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mahdi Al-Shirazi',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF1E3A6D),
        scaffoldBackgroundColor: const Color(0xFFF5F7FA),
        useMaterial3: true,
      ),
      home: const MainScreen(), // الصفحة (Page) الرئيسية الآن هي MainScreen
    );
  }
}

// تحويل الشاشة (Screen) إلى StatefulWidget (حالة متغيرة) للسماح بتغيير التبويبات (Tabs)
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0; // متغير (Variable) لتحديد التبويب (Tab) الحالي

  // قائمة (List) تحتوي على الشاشات (Screens) التي سيتم التنقل (Navigation) بينها
  final List<Widget> _screens = [
    const HomeScreenBody(), // 0: الرئيسية
    const AudioPlayerScreen(), // 1: الصوتيات (الشاشة الجديدة)
    const Center(child: Text('المكتبة (Library) قريباً')), // 2: المكتبة
    const Center(child: Text('المزيد (More) قريباً')), // 3: المزيد
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // الجسم (Body) يتغير بناءً على التبويب (Tab) المختار
      body: _screens[_currentIndex], 
      
      // شريط التنقل السفلي (Bottom Navigation Bar)
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index; // تغيير التبويب الحالي
          });
        },
        selectedItemColor: const Color(0xFF1E3A6D),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'الرئيسية'),
          BottomNavigationBarItem(icon: Icon(Icons.headphones), label: 'الصوتيات'),
          BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: 'المكتبة'),
          BottomNavigationBarItem(icon: Icon(Icons.more_horiz), label: 'المزيد'),
        ],
      ),
    );
  }
}

// --- هنا نضع محتوى الشاشة (Screen) الرئيسية الذي كتبناه سابقاً ---
class HomeScreenBody extends StatelessWidget {
  const HomeScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'الموقع الرسمي للسيد مهدي الشيرازي',
          style: TextStyle(color: Color(0xFF1E3A6D), fontSize: 16, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        leading: IconButton(icon: const Icon(Icons.menu, color: Color(0xFF1E3A6D)), onPressed: () {}),
        actions: [IconButton(icon: const Icon(Icons.search, color: Color(0xFF1E3A6D)), onPressed: () {})],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const PrayerTimesCard(),
              const SizedBox(height: 24),
              const Text('الأقسام الرئيسية', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1E3A6D))),
              const SizedBox(height: 12),
              const CategoriesGrid(),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('أحدث المقاطع', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1E3A6D))),
                  TextButton(onPressed: () {}, child: const Text('عرض الكل', style: TextStyle(color: Colors.blueGrey))),
                ],
              ),
              const SizedBox(height: 12),
              const VideoCard(),
            ],
          ),
        ),
      ),
    );
  }
}

// --- بقية الواجهات الفرعية (Sub-Widgets) (نفس الكود السابق) ---
class PrayerTimesCard extends StatelessWidget {
  const PrayerTimesCard({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1E3A6D),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: const Color(0xFF1E3A6D).withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 5))],
      ),
      child: const Column(
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.access_time, color: Colors.amber), SizedBox(width: 8), Text('مواقيت الصلاة', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold))]),
          SizedBox(height: 16),
          Text('صلاة الظهر: 12:15 م', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text('متبقي 45 دقيقة', style: TextStyle(color: Colors.white70, fontSize: 14)),
        ],
      ),
    );
  }
}

class CategoriesGrid extends StatelessWidget {
  const CategoriesGrid({super.key});
  final List<Map<String, dynamic>> categories = const [
    {'title': 'أدعية وزيارات', 'icon': Icons.pan_tool, 'sub': 'الأدعية المأثورة'},
    {'title': 'التفسير', 'icon': Icons.menu_book, 'sub': 'تفاسير قرآنية قيمة'},
    {'title': 'السيرة الذاتية', 'icon': Icons.person, 'sub': 'تعرف على مسيرة السيد'},
    {'title': 'المحاضرات', 'icon': Icons.mic, 'sub': 'دروس ومحاضرات صوتية'},
    {'title': 'الأخبار', 'icon': Icons.newspaper, 'sub': 'آخر الأخبار والفعاليات'},
    {'title': 'المؤلفات', 'icon': Icons.edit, 'sub': 'كتب ومؤلفات قيمة'},
    {'title': 'وصايا وارشادات', 'icon': Icons.format_quote, 'sub': 'توجيهات أخلاقية'},
    {'title': 'المكتبة', 'icon': Icons.library_books, 'sub': 'مجموعة من الكتب'},
  ];
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 1.1),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        return Container(
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 2))]),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(categories[index]['icon'], size: 40, color: const Color(0xFF1E3A6D)),
              const SizedBox(height: 12),
              Text(categories[index]['title'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF1E3A6D))),
              const SizedBox(height: 4),
              Text(categories[index]['sub'], style: const TextStyle(fontSize: 12, color: Colors.grey), textAlign: TextAlign.center),
            ],
          ),
        );
      },
    );
  }
}

class VideoCard extends StatelessWidget {
  const VideoCard({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 2))]),
      child: Column(
        children: [
          Container(
            height: 180,
            decoration: const BoxDecoration(borderRadius: BorderRadius.vertical(top: Radius.circular(16)), color: Colors.black87),
            child: const Center(child: Icon(Icons.play_circle_fill, size: 60, color: Colors.white)),
          ),
          const Padding(
            padding: EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('فلسفة العبادات في ضوء خطبة السيدة الزهراء (ع)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF1E3A6D))),
                SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.access_time, size: 16, color: Colors.grey),
                    SizedBox(width: 4),
                    Text('1:08:00', style: TextStyle(color: Colors.grey, fontSize: 12)),
                    Spacer(),
                    Icon(Icons.share, size: 20, color: Colors.grey),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
