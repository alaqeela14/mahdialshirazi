// استيراد (Import) مكتبة (Material) ماتيريال
import 'package:flutter/material.dart';
// استيراد (Import) مكتبة (audioplayers) لتشغيل الصوت
import 'package:audioplayers/audioplayers.dart';

// تحويل (Convert) الشاشة (Screen) إلى StatefulWidget (ويدجت متغيرة الحالة) لكي نتحكم (control) بالصوت
class AudioPlayerScreen extends StatefulWidget {
  const AudioPlayerScreen({super.key});

  @override
  State<AudioPlayerScreen> createState() => _AudioPlayerScreenState();
}

class _AudioPlayerScreenState extends State<AudioPlayerScreen> {
  // إنشاء (Create) مشغل (player) صوت (audio) جديد
  final AudioPlayer audioPlayer = AudioPlayer();
  bool isPlaying = false; // متغير (variable) لمعرفة (to know) هل الصوت يعمل (playing) أم لا
  Duration duration = Duration.zero; // مدة (duration) الملف (file) الصوتي
  Duration position = Duration.zero; // موقع (position) التشغيل الحالي

  @override
  void initState() {
    super.initState();
    
    // الاستماع (Listen) لتغيرات (changes) حالة (state) المشغل (player)
    audioPlayer.onPlayerStateChanged.listen((state) {
      setState(() {
        isPlaying = state == PlayerState.playing;
      });
    });

    // الاستماع (Listen) لمدة (duration) الملف الصوتي الكلية
    audioPlayer.onDurationChanged.listen((newDuration) {
      setState(() {
        duration = newDuration;
      });
    });

    // الاستماع (Listen) لموقع (position) التشغيل الحالي
    audioPlayer.onPositionChanged.listen((newPosition) {
      setState(() {
        position = newPosition;
      });
    });
  }

  @override
  void dispose() {
    audioPlayer.dispose(); // إغلاق (dispose) المشغل عند الخروج لتوفير البطارية
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.keyboard_arrow_down, color: Color(0xFF1E3A6D), size: 30),
          onPressed: () {},
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert, color: Color(0xFF1E3A6D)),
            onPressed: () {},
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF1E3A6D).withOpacity(0.2),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
                image: const DecorationImage(
                  image: NetworkImage('https://via.placeholder.com/250'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 40),
            const Text(
              'فلسفة العبادات في ضوء خطبة السيدة الزهراء (ع)',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1E3A6D)),
            ),
            const SizedBox(height: 10),
            const Text(
              'السيد مهدي الحسيني الشيرازي',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 30),

            // شريط التقدم (Progress Slider)
            Slider(
              min: 0,
              max: duration.inSeconds.toDouble(), // الحد الأقصى هو مدة الملف
              value: position.inSeconds.toDouble(), // القيمة الحالية هي موقع التشغيل
              onChanged: (value) async {
                final newPosition = Duration(seconds: value.toInt());
                await audioPlayer.seek(newPosition); // الانتقال (seek) للموقع الجديد
              },
              activeColor: const Color(0xFF1E3A6D),
              inactiveColor: Colors.grey[300],
            ),
            
            // عرض (Display) الوقت (Time)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(position.toString().split('.').first, style: const TextStyle(color: Colors.grey)),
                  Text(duration.toString().split('.').first, style: const TextStyle(color: Colors.grey)),
                ],
              ),
            ),
            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(
                  icon: const Icon(Icons.replay_10, size: 30, color: Colors.grey), 
                  onPressed: () {
                    // الانتقال (seek) للخلف 10 ثواني
                    audioPlayer.seek(position - const Duration(seconds: 10));
                  }
                ),
                // زر (Button) التشغيل (Play) والإيقاف (Pause)
                Container(
                  decoration: const BoxDecoration(
                    color: Color(0xFF1E3A6D),
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    icon: Icon(
                      isPlaying ? Icons.pause : Icons.play_arrow, // تغيير (Change) الأيقونة (icon) بناءً على الحالة
                      size: 50, 
                      color: Colors.white
                    ),
                    onPressed: () async {
                      if (isPlaying) {
                        await audioPlayer.pause(); // إيقاف مؤقت (Pause)
                      } else {
                        // تشغيل (Play) رابط (URL) صوتي تجريبي (test)
                        await audioPlayer.play(UrlSource('https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3'));
                      }
                    },
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.forward_10, size: 30, color: Colors.grey), 
                  onPressed: () {
                    // الانتقال (seek) للأمام 10 ثواني
                    audioPlayer.seek(position + const Duration(seconds: 10));
                  }
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
