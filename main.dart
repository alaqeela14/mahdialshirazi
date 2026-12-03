// استيراد (Import) مكتبة (Material) ماتيريال الخاصة بتصميم واجهات (UI) جوجل
import 'package:flutter/material.dart';

// نقطة البداية (Entry Point) لتشغيل التطبيق (App)
void main() {
  runApp(const MahdiAlShiraziApp());
}

// الصنف (Class) الرئيسي للتطبيق (App)
class MahdiAlShiraziApp extends StatelessWidget {
  const MahdiAlShiraziApp({super.key});

  // بناء (Build) واجهة (UI) التطبيق
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mahdi Al-Shirazi', // عنوان (Title) التطبيق (App)
      debugShowCheckedModeBanner: false, // إخفاء شريط (Banner) التصحيح (Debug)
      
      // الثيم (Theme) أو الألوان العامة
      theme: ThemeData(
        primaryColor: const Color(0xFF1E3A6D), // اللون الأزرق الداكن
        scaffoldBackgroundColor: const Color(0xFFF5F7FA), // خلفية (Background) فاتحة
        useMaterial3: true, // استخدام تصميم (Material 3) ماتيريال 3
      ),
      
      // الصفحة (Page/Screen) الرئيسية
      home: const HomeScreen(),
    );
  }
}

// الشاشة (Screen) الرئيسية
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // الهيكل (Scaffold) الأساسي للصفحة
    return Scaffold(
      
      // 1. الشريط العلوي (AppBar)
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'الموقع الرسمي للسيد مهدي الشيرازي',
          style: TextStyle(color: Color(0xFF1E3A6D), fontSize: 16, fontWeight: FontWeight.bold),
        ),
        centerTitle: true, // توسيط (Center) العنوان (Title)
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Color(0xFF1E3A6D)),
          onPressed: () {}, // زر (Button) القائمة (Menu)
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Color(0xFF1E3A6D)),
            onPressed: () {}, // زر (Button) البحث (Search)
          ),
        ],
      ),
      
      // 2. المحتوى (Body) أو جسم الصفحة
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0), // مسافة (Padding) 16 بكسل
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              
              // بطاقة (Card) مواقيت الصلاة
              const PrayerTimesCard(),
              const SizedBox(height: 24), // مساحة (Space) فارغة 24 بكسل

              // عنوان قسم (Section) الأقسام الرئيسية
              const Text(
                'الأقسام الرئيسية',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1E3A6D)),
              ),
              const SizedBox(height: 12),
              
              // شبكة (Grid) الأقسام (8 بطاقات)
              const CategoriesGrid(),
              
              const SizedBox(height: 24),

              // عنوان قسم (Section) أحدث المقاطع
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'أحدث المقاطع',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1E3A6D)),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text('عرض الكل', style: TextStyle(color: Colors.blueGrey)),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              
              // بطاقة (Card) الفيديو
              const VideoCard(),
            ],
          ),
        ),
      ),

      // 3. شريط التنقل السفلي (BottomNavigationBar)
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: const Color(0xFF1E3A6D), // لون العنصر المحدد
        unselectedItemColor: Colors.grey, // لون العناصر غير المحددة
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'الرئيسية'), // أيقونة (Icon) الرئيسية
          BottomNavigationBarItem(icon: Icon(Icons.headphones), label: 'الصوتيات'), // أيقونة (Icon) الصوتيات
          BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: 'المكتبة'), // أيقونة (Icon) المكتبة
          BottomNavigationBarItem(icon: Icon(Icons.more_horiz), label: 'المزيد'), // أيقونة (Icon) المزيد
        ],
      ),
    );
  }
}

// ================= الواجهات الفرعية (Sub-Widgets) =================

// عنصر الواجهة (Widget) الخاص ببطاقة مواقيت الصلاة
class PrayerTimesCard extends StatelessWidget {
  const PrayerTimesCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1E3A6D),
        borderRadius: BorderRadius.circular(16), // حواف دائرية (Border Radius)
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1E3A6D).withOpacity(0.3), // ظل (Shadow)
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: const Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.access_time, color: Colors.amber),
              SizedBox(width: 8),
              Text('مواقيت الصلاة', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            ],
          ),
          SizedBox(height: 16),
          Text('صلاة الظهر: 12:15 م', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text('متبقي 45 دقيقة', style: TextStyle(color: Colors.white70, fontSize: 14)),
        ],
      ),
    );
  }
}

// عنصر الواجهة (Widget) الخاص بشبكة الأقسام
class CategoriesGrid extends StatelessWidget {
  const CategoriesGrid({super.key});

  // قائمة (List) البيانات (Data) الخاصة بالبطاقات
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
      physics: const NeverScrollableScrollPhysics(), // منع التمرير (Scroll) الداخلي
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, // عدد الأعمدة (Columns) في الصف = 2
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.1, // نسبة العرض إلى الارتفاع
      ),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(categories[index]['icon'], size: 40, color: const Color(0xFF1E3A6D)),
              const SizedBox(height: 12),
              Text(
                categories[index]['title'],
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF1E3A6D)),
              ),
              const SizedBox(height: 4),
              Text(
                categories[index]['sub'],
                style: const TextStyle(fontSize: 12, color: Colors.grey),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        );
      },
    );
  }
}

// عنصر الواجهة (Widget) الخاص ببطاقة الفيديو
class VideoCard extends StatelessWidget {
  const VideoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 2)),
        ],
      ),
      child: Column(
        children: [
          // مساحة (Space) الفيديو (سيتم استبدالها بمشغل (Player) لاحقاً)
          Container(
            height: 180,
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
              color: Colors.black87,
            ),
            child: const Center(
              child: Icon(Icons.play_circle_fill, size: 60, color: Colors.white), // أيقونة (Icon) تشغيل (Play)
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'فلسفة العبادات في ضوء خطبة السيدة الزهراء (ع)',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF1E3A6D)),
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.access_time, size: 16, color: Colors.grey),
                    SizedBox(width: 4),
                    Text('1:08:00', style: TextStyle(color: Colors.grey, fontSize: 12)),
                    Spacer(),
                    Icon(Icons.share, size: 20, color: Colors.grey), // أيقونة (Icon) المشاركة (Share)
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
