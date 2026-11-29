import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'features/learning/learning_page.dart';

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

class AcademyHomePage extends StatefulWidget {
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
  State<AcademyHomePage> createState() => _AcademyHomePageState();
}

class _AcademyHomePageState extends State<AcademyHomePage> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      const _DashboardPage(),
      const LearningPage(),
      const ScriptLibraryPage(),
      const _ProfilePage(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('آکادمی ترموکس', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            tooltip: 'جست‌وجوی اسکریپت‌ها',
            onPressed: () => setState(() => _selectedIndex = 2),
            icon: const Icon(Icons.search),
          ),
        ],
      ),
      body: IndexedStack(index: _selectedIndex, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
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

class _DashboardPage extends StatelessWidget {
  const _DashboardPage();

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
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
                Text('${AcademyHomePage.courses.length} دوره', style: Theme.of(context).textTheme.bodySmall),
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
              (context, index) => _CourseCard(course: AcademyHomePage.courses[index]),
              childCount: AcademyHomePage.courses.length,
            ),
          ),
        ),
      ],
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
              CircleAvatar(backgroundColor: course.color.withValues(alpha: 0.12), foregroundColor: course.color, child: Icon(course.icon)),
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

class _LearningPage extends StatelessWidget {
  const _LearningPage();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('دوره‌های آموزشی', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text('مسیر یادگیری را از مبانی شروع کن و پس از تمرین هر درس به سراغ موضوع بعدی برو.'),
        const SizedBox(height: 16),
        for (final course in AcademyHomePage.courses) ...[
          _CourseCardWide(course: course),
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}

class _CourseCardWide extends StatelessWidget {
  const _CourseCardWide({required this.course});
  final CourseCategory course;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(course.icon, color: course.color, size: 30),
        title: Text(course.title),
        subtitle: Text('${course.subtitle} • ${course.lessons} درس'),
        trailing: const Icon(Icons.chevron_left),
      ),
    );
  }
}

class _ProfilePage extends StatelessWidget {
  const _ProfilePage();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(radius: 36, child: Icon(Icons.person_outline, size: 38)),
            SizedBox(height: 12),
            Text('پروفایل یادگیری', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 6),
            Text('پیشرفت و نشان‌های آموزشی در نسخه‌های بعدی فعال می‌شوند.', textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

class ScriptLibraryPage extends StatefulWidget {
  const ScriptLibraryPage({super.key});

  @override
  State<ScriptLibraryPage> createState() => _ScriptLibraryPageState();
}

class _ScriptLibraryPageState extends State<ScriptLibraryPage> {
  final TextEditingController _searchController = TextEditingController();
  String _category = 'همه';

  static const categories = ['همه', 'مقدماتی', 'فایل‌ها', 'سیستم', 'شبکه', 'برنامه‌نویسی'];

  List<TermuxScript> get _filteredScripts {
    final query = _searchController.text.trim().toLowerCase();
    return termuxScripts.where((script) {
      final matchesCategory = _category == 'همه' || script.category == _category;
      final searchable = '${script.title} ${script.description} ${script.command}'.toLowerCase();
      return matchesCategory && (query.isEmpty || searchable.contains(query));
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scripts = _filteredScripts;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: TextField(
            controller: _searchController,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              hintText: 'جست‌وجوی دستور یا کاربرد آن...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: IconButton(
                tooltip: 'پاک کردن جست‌وجو',
                onPressed: () {
                  _searchController.clear();
                  setState(() {});
                },
                icon: const Icon(Icons.close),
              ),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
            ),
          ),
        ),
        SizedBox(
          height: 48,
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            scrollDirection: Axis.horizontal,
            children: [
              for (final category in categories)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: ChoiceChip(
                    label: Text(category),
                    selected: _category == category,
                    onSelected: (_) => setState(() => _category = category),
                  ),
                ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: Row(
            children: [
              Text('کتابخانه دستورات', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
              const Spacer(),
              Text('${scripts.length} دستور', style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        ),
        Expanded(
          child: scripts.isEmpty
              ? const Center(child: Text('دستوری با این عبارت پیدا نشد.'))
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                  itemCount: scripts.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, index) => _ScriptCard(
                    script: scripts[index],
                    onTap: () => _showScriptDetails(context, scripts[index]),
                  ),
                ),
        ),
      ],
    );
  }

  void _showScriptDetails(BuildContext context, TermuxScript script) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(script.title, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(script.description),
                const SizedBox(height: 16),
                _DetailHeading(title: 'دستور قابل کپی'),
                _CommandPanel(command: script.command),
                const SizedBox(height: 14),
                _DetailHeading(title: 'این دستور چه کاری انجام می‌دهد؟'),
                Text(script.explanation),
                const SizedBox(height: 14),
                _DetailHeading(title: 'پیش‌نیاز و روش اجرا'),
                Text(script.requirements),
                const SizedBox(height: 14),
                _DetailHeading(title: 'خروجی مورد انتظار'),
                Text(script.expectedOutput),
                const SizedBox(height: 14),
                _DetailHeading(title: 'نکته ایمنی'),
                Text(script.safetyNote),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () => _copyCommand(context, script.command),
                    icon: const Icon(Icons.copy),
                    label: const Text('کپی دستور'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _copyCommand(BuildContext context, String command) async {
    await Clipboard.setData(ClipboardData(text: command));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('دستور در کلیپ‌بورد کپی شد.')),
    );
  }
}

class _ScriptCard extends StatelessWidget {
  const _ScriptCard({required this.script, required this.onTap});
  final TermuxScript script;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18), side: const BorderSide(color: Color(0xFFEAE6F0))),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(child: Text(script.title, style: const TextStyle(fontWeight: FontWeight.bold))),
                  Chip(label: Text(script.level), visualDensity: VisualDensity.compact),
                ],
              ),
              Text(script.description, style: Theme.of(context).textTheme.bodySmall),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: const Color(0xFF211B35), borderRadius: BorderRadius.circular(12)),
                child: Text(script.command, maxLines: 3, overflow: TextOverflow.ellipsis, textDirection: TextDirection.ltr, style: const TextStyle(color: Color(0xFFE7DFF8), fontFamily: 'monospace', fontSize: 12)),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Text(script.category, style: Theme.of(context).textTheme.labelSmall),
                  const Spacer(),
                  const Text('مشاهده توضیحات', style: TextStyle(color: Color(0xFF6750A4), fontSize: 12)),
                  const Icon(Icons.chevron_left, size: 18, color: Color(0xFF6750A4)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CommandPanel extends StatelessWidget {
  const _CommandPanel({required this.command});
  final String command;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: const Color(0xFF211B35), borderRadius: BorderRadius.circular(14)),
      child: SelectableText(command, textDirection: TextDirection.ltr, style: const TextStyle(color: Color(0xFFE7DFF8), fontFamily: 'monospace', height: 1.5)),
    );
  }
}

class _DetailHeading extends StatelessWidget {
  const _DetailHeading({required this.title});
  final String title;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      );
}

class TermuxScript {
  const TermuxScript({
    required this.title,
    required this.description,
    required this.command,
    required this.category,
    required this.level,
    required this.explanation,
    required this.requirements,
    required this.expectedOutput,
    required this.safetyNote,
  });

  final String title;
  final String description;
  final String command;
  final String category;
  final String level;
  final String explanation;
  final String requirements;
  final String expectedOutput;
  final String safetyNote;
}

const termuxScripts = <TermuxScript>[
  TermuxScript(
    title: 'به‌روزرسانی فهرست بسته‌ها',
    description: 'دریافت فهرست تازه بسته‌ها از مخازن تنظیم‌شده.',
    command: 'pkg update',
    category: 'مقدماتی',
    level: 'مبتدی',
    explanation: 'اطلاعات بسته‌های موجود را از مخازن دریافت می‌کند. این فرمان به‌تنهایی بسته‌های نصب‌شده را ارتقا نمی‌دهد.',
    requirements: 'اتصال اینترنت و نصب بودن Termux از منبع معتبر لازم است. فرمان را در خط فرمان Termux اجرا کنید.',
    expectedOutput: 'نمایش نام مخازن، دریافت فهرست‌ها و پایان بدون خطای مخزن.',
    safetyNote: 'این فرمان معمولاً فقط فراداده بسته‌ها را به‌روزرسانی می‌کند؛ پیام خطا یا مخزن نامعتبر را نادیده نگیرید.',
  ),
  TermuxScript(
    title: 'ارتقای بسته‌های نصب‌شده',
    description: 'به‌روزرسانی بسته‌های نصب‌شده به نسخه‌های ارائه‌شده در مخازن.',
    command: 'pkg upgrade',
    category: 'سیستم',
    level: 'مبتدی',
    explanation: 'نسخه بسته‌های نصب‌شده را با نسخه‌های موجود در مخازن مقایسه و در صورت تأیید کاربر ارتقا می‌دهد.',
    requirements: 'ابتدا pkg update را اجرا کنید و فضای ذخیره‌سازی کافی داشته باشید.',
    expectedOutput: 'فهرست بسته‌های قابل ارتقا و درخواست تأیید در صورت نیاز.',
    safetyNote: 'پیش از تأیید تغییرات بزرگ، پیام‌های بسته‌ها را بخوانید و از فایل‌های مهم خود نسخه پشتیبان داشته باشید.',
  ),
  TermuxScript(
    title: 'ساخت پوشه تمرین',
    description: 'ایجاد پوشه‌ای به نام practice در مسیر فعلی.',
    command: 'mkdir -p ~/practice',
    category: 'فایل‌ها',
    level: 'مبتدی',
    explanation: 'گزینه -p باعث می‌شود اگر پوشه از قبل وجود داشته باشد خطا ایجاد نشود؛ علامت ~ به پوشه خانه کاربر اشاره می‌کند.',
    requirements: 'به نصب بسته اضافی نیاز ندارد.',
    expectedOutput: 'در صورت موفقیت معمولاً خروجی متنی ندارد. برای بررسی از ls -ld ~/practice استفاده کنید.',
    safetyNote: 'این فرمان فقط پوشه را ایجاد می‌کند و فایل‌های موجود را حذف نمی‌کند.',
  ),
  TermuxScript(
    title: 'نمایش اطلاعات محیط',
    description: 'نمایش نام کاربر، مسیر فعلی و نسخه هسته قابل مشاهده.',
    command: 'printf "User: %s\\nHome: %s\\nDirectory: %s\\n" "$USER" "$HOME" "$PWD"\nuname -a',
    category: 'سیستم',
    level: 'مبتدی',
    explanation: 'printf متغیرهای محیطی را چاپ می‌کند و uname -a اطلاعات هسته و معماری محیط را نشان می‌دهد.',
    requirements: 'ابزارهای پایه Termux؛ بدون نصب اضافی.',
    expectedOutput: 'چند خط شامل نام کاربر، مسیر خانه، مسیر فعلی و اطلاعات هسته.',
    safetyNote: 'خروجی ممکن است اطلاعات محیط دستگاه را آشکار کند؛ آن را عمومی منتشر نکنید.',
  ),
  TermuxScript(
    title: 'بررسی اتصال اینترنت',
    description: 'آزمایش دسترسی HTTP به یک نشانی عمومی با curl.',
    command: 'curl -I --max-time 10 https://example.com',
    category: 'شبکه',
    level: 'مبتدی',
    explanation: 'curl درخواست HTTP از نوع HEAD می‌فرستد تا سرآیندهای پاسخ را دریافت کند. محدودیت زمانی از انتظار طولانی جلوگیری می‌کند.',
    requirements: 'برای استفاده از curl در صورت نصب نبودن: pkg install curl',
    expectedOutput: 'در صورت اتصال موفق، خط وضعیت مانند HTTP/2 200 یا HTTP/1.1 200 مشاهده می‌شود.',
    safetyNote: 'این فرمان فقط به دامنه example.com درخواست می‌فرستد و اطلاعات شخصی ارسال نمی‌کند.',
  ),
  TermuxScript(
    title: 'ساخت و اجرای اسکریپت Bash',
    description: 'ایجاد یک اسکریپت ساده و اجرای آن در پوشه خانه.',
    command: 'cat > ~/hello-termux.sh <<\'EOF\'\n#!/data/data/com.termux/files/usr/bin/bash\nset -eu\nprintf "سلام از Termux!\\n"\nEOF\nchmod +x ~/hello-termux.sh\n~/hello-termux.sh',
    category: 'برنامه‌نویسی',
    level: 'مبتدی',
    explanation: 'بخش cat فایل را می‌سازد، shebang مسیر Bash در Termux را مشخص می‌کند، chmod اجازه اجرا می‌دهد و خط آخر اسکریپت را اجرا می‌کند.',
    requirements: 'Bash که به‌صورت پیش‌فرض در Termux موجود است.',
    expectedOutput: 'سلام از Termux!',
    safetyNote: 'محتوای فایل را قبل از اجرا بررسی کنید. این نمونه فقط یک پیام چاپ می‌کند.',
  ),
  TermuxScript(
    title: 'نصب Python',
    description: 'نصب مفسر Python از مخازن Termux.',
    command: 'pkg install python',
    category: 'برنامه‌نویسی',
    level: 'مبتدی',
    explanation: 'بسته Python و وابستگی‌های لازم را از مخازن Termux نصب می‌کند.',
    requirements: 'اتصال اینترنت و فضای ذخیره‌سازی کافی.',
    expectedOutput: 'نمایش بسته‌ها و درخواست تأیید نصب در صورت نیاز؛ سپس بررسی با python --version.',
    safetyNote: 'بسته را از مخازن رسمی و به‌روز Termux نصب کنید.',
  ),
  TermuxScript(
    title: 'نمایش نسخه Git',
    description: 'بررسی نصب بودن Git و نمایش نسخه آن.',
    command: 'git --version',
    category: 'برنامه‌نویسی',
    level: 'مبتدی',
    explanation: 'نسخه نصب‌شده Git را چاپ می‌کند و برای بررسی آماده بودن محیط توسعه مفید است.',
    requirements: 'در صورت نصب نبودن: pkg install git',
    expectedOutput: 'متنی مانند git version 2.x.x.',
    safetyNote: 'این فرمان فقط نسخه ابزار را نمایش می‌دهد و تغییری در فایل‌ها ایجاد نمی‌کند.',
  ),
];

class CourseCategory {
  const CourseCategory({required this.title, required this.subtitle, required this.lessons, required this.icon, required this.color});
  final String title;
  final String subtitle;
  final int lessons;
  final IconData icon;
  final Color color;
}
