import 'package:flutter/material.dart';

void main() {
  runApp(const TermuxAcademyApp());
}

class TermuxAcademyApp extends StatelessWidget {
  const TermuxAcademyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFF6750A4);
    return MaterialApp(
      title: 'آکادمی ترموکس',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: seed),
        scaffoldBackgroundColor: const Color(0xFFF7F5FA),
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: AcademyHomePage(),
      ),
    );
  }
}

class AcademyHomePage extends StatelessWidget {
  const AcademyHomePage({super.key});

  static const courses = <CourseCategory>[
    CourseCategory(title: 'شروع با Termux', subtitle: 'نصب، راه‌اندازی و تنظیمات اولیه', lessons: 8, icon: Icons.terminal, color: Color(0xFF6750A4)),
    CourseCategory(title: 'دستورات لینوکس', subtitle: 'فایل‌ها، پوشه‌ها و مدیریت سیستم', lessons: 24, icon: Icons.folder_copy_outlined, color: Color(0xFF006C51)),
    CourseCategory(title: 'اسکریپت‌نویسی Bash', subtitle: 'متغیرها، شرط‌ها، حلقه‌ها و توابع', lessons: 18, icon: Icons.code, color: Color(0xFF9A4600)),
    CourseCategory(title: 'برنامه‌نویسی Python', subtitle: 'اجرای پایتون و ساخت ابزارهای کاربردی', lessons: 20, icon: Icons.data_object, color: Color(0xFF315DA8)),
    CourseCategory(title: 'Git و GitHub', subtitle: 'مدیریت نسخه و همکاری در پروژه‌ها', lessons: 12, icon: Icons.account_tree_outlined, color: Color(0xFF8B3A62)),
    CourseCategory(title: 'شبکه و SSH', subtitle: 'ابزارهای عیب‌یابی و اتصال امن', lessons: 16, icon: Icons.lan_outlined, color: Color(0xFF006875)),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('آکادمی ترموکس', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(tooltip: 'جست‌وجو', onPressed: () {}, icon: const Icon(Icons.search)),
          IconButton(tooltip: 'نشان‌شده‌ها', onPressed: () {}, icon: const Icon(Icons.bookmark_border)),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
              child: _WelcomeCard(),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Text('مسیرهای یادگیری', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                  const Spacer(),
                  Text('${courses.length} دوره', style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.92,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) => _CourseCard(course: courses[index]),
                childCount: courses.length,
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: 0,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'خانه'),
          NavigationDestination(icon: Icon(Icons.menu_book_outlined), label: 'آموزش'),
          NavigationDestination(icon: Icon(Icons.terminal), label: 'اسکریپت‌ها'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'پروفایل'),
        ],
      ),
    );
  }
}

class _WelcomeCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF211B35),
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.terminal, color: Color(0xFFD0BCFF), size: 32),
            const SizedBox(height: 12),
            Text('از صفر تا تسلط بر Termux', style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('یادگیری گام‌به‌گام لینوکس، اسکریپت‌نویسی و ابزارهای حرفه‌ای؛ همراه با مثال‌های قابل کپی.', style: TextStyle(color: Color(0xFFE7DFF8), height: 1.6)),
            const SizedBox(height: 16),
            const LinearProgressIndicator(value: 0, backgroundColor: Color(0xFF514763), color: Color(0xFFD0BCFF)),
            const SizedBox(height: 8),
            const Text('پیشرفت یادگیری: هنوز شروع نشده', style: TextStyle(color: Color(0xFFE7DFF8), fontSize: 12)),
          ],
        ),
      ),
    );
  }
}

class _CourseCard extends StatelessWidget {
  const _CourseCard({required this.course});
  final CourseCategory course;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20), side: const BorderSide(color: Color(0xFFEAE6F0))),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () {},
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                backgroundColor: course.color.withValues(alpha: 0.12),
                foregroundColor: course.color,
                child: Icon(course.icon),
              ),
              const Spacer(),
              Text(course.title, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 5),
              Text(course.subtitle, maxLines: 2, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.black54)),
              const SizedBox(height: 10),
              Text('${course.lessons} درس', style: TextStyle(color: course.color, fontWeight: FontWeight.w600, fontSize: 12)),
            ],
          ),
        ),
      ),
    );
  }
}

class CourseCategory {
  const CourseCategory({required this.title, required this.subtitle, required this.lessons, required this.icon, required this.color});
  final String title;
  final String subtitle;
  final int lessons;
  final IconData icon;
  final Color color;
}
