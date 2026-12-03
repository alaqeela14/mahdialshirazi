// استيراد (Import) مكتبة (Material) ماتيريال
import 'package:flutter/material.dart';

// الشاشة (Screen) الخاصة بمشغل الصوت (Audio Player)
class AudioPlayerScreen extends StatelessWidget {
  const AudioPlayerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA), // لون الخلفية (Background)
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.keyboard_arrow_down, color: Color(0xFF1E3A6D), size: 30),
          onPressed: () {}, // زر (Button) الإغلاق
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert, color: Color(0xFF1E3A6D)),
            onPressed: () {}, // زر (Button) المزيد
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // توسيط (Center) المحتوى
          children: [
            // صورة (Image) الغلاف للمحاضرة
            Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24), // حواف دائرية
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF1E3A6D).withOpacity(0.2),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
                image: const DecorationImage(
                  image: NetworkImage('https://via.placeholder.com/250'), // رابط (Link) صورة مؤقتة
                  fit: BoxFit.cover, // طريقة ملء الصورة
                ),
              ),
            ),
            const SizedBox(height: 40),
            
            // عنوان (Title) المحاضرة
            const Text(
              'فلسفة العبادات في ضوء خطبة السيدة الزهراء (ع)',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1E3A6D)),
            ),
            const SizedBox(height: 10),
            
            // اسم (Name) المحاضر
            const Text(
              'السيد مهدي الحسيني الشيرازي',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 30),

            // شريط التقدم (Progress Slider)
            Slider(
              value: 0.3, // القيمة الحالية (Current Value)
              onChanged: (value) {}, // دالة التغيير (Change Function)
              activeColor: const Color(0xFF1E3A6D), // لون الجزء النشط
              inactiveColor: Colors.grey[300], // لون الجزء غير النشط
            ),
            
            // أزرار (Buttons) التحكم (Controls)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(icon: const Icon(Icons.replay_10, size: 30, color: Colors.grey), onPressed: () {}), // تراجع 10 ثواني
                // زر (Button) التشغيل والإيقاف (Play/Pause)
                Container(
                  decoration: const BoxDecoration(
                    color: Color(0xFF1E3A6D),
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.play_arrow, size: 50, color: Colors.white),
                    onPressed: () {}, // دالة التشغيل (Play Function)
                  ),
                ),
                IconButton(icon: const Icon(Icons.forward_10, size: 30, color: Colors.grey), onPressed: () {}), // تقدم 10 ثواني
              ],
            ),
          ],
        ),
      ),
    );
  }
}
