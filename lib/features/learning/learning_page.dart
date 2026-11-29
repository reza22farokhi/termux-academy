import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AcademyLesson {
  const AcademyLesson({required this.id, required this.title, required this.goal, required this.prerequisites, required this.command, required this.explanation, required this.expectedOutput, required this.safety});
  final String id, title, goal, prerequisites, command, explanation, expectedOutput, safety;
}

const academyLessons = <AcademyLesson>[
  AcademyLesson(id:'intro',title:'آشنایی با Termux و ترمینال',goal:'شناخت محیط ترمینال و اجرای نخستین دستورها',prerequisites:'نصب Termux از منبع معتبر',command:'whoami\npwd\necho "Hello Termux"',explanation:'whoami نام کاربر، pwd مسیر فعلی و echo متن دلخواه را نمایش می‌دهد.',expectedOutput:'نام کاربر، مسیر فعلی و عبارت Hello Termux.',safety:'این دستورها فقط اطلاعات محیط را نمایش می‌دهند.'),
  AcademyLesson(id:'update',title:'به‌روزرسانی مخازن و بسته‌ها',goal:'آماده‌سازی محیط برای نصب ابزارها',prerequisites:'اتصال اینترنت پایدار',command:'pkg update\npkg upgrade',explanation:'دستور اول فهرست بسته‌ها را تازه می‌کند و دستور دوم بسته‌های نصب‌شده را ارتقا می‌دهد.',expectedOutput:'فهرست مخازن و بسته‌های قابل ارتقا نمایش داده می‌شود.',safety:'پیش از تأیید تغییرات، خلاصه عملیات را بخوانید و از داده‌های مهم نسخه پشتیبان داشته باشید.'),
  AcademyLesson(id:'files',title:'مدیریت فایل و پوشه',goal:'ساخت پوشه و مشاهده فایل‌ها',prerequisites:'آشنایی با مسیر ترمینال',command:'mkdir -p ~/practice\ncd ~/practice\npwd\ntouch notes.txt\nls -la',explanation:'mkdir پوشه می‌سازد، cd وارد آن می‌شود، pwd مسیر را نشان می‌دهد، touch فایل خالی می‌سازد و ls محتویات را فهرست می‌کند.',expectedOutput:'مسیر practice و فایل notes.txt در فهرست دیده می‌شود.',safety:'این تمرین فقط در پوشه practice فایل می‌سازد؛ از حذف بازگشتی مسیرهای ناشناس خودداری کنید.'),
  AcademyLesson(id:'text',title:'خواندن و ویرایش فایل متنی',goal:'نوشتن و خواندن متن در فایل',prerequisites:'آشنایی با فایل‌ها و پوشه‌ها',command:'cd ~/practice\nprintf "My first Termux note\\n" > notes.txt\ncat notes.txt',explanation:'printf متن را ذخیره می‌کند و cat محتوای فایل را نمایش می‌دهد. علامت > محتوای قبلی فایل را جایگزین می‌کند.',expectedOutput:'عبارت My first Termux note نمایش داده می‌شود.',safety:'علامت > فایل مقصد را بازنویسی می‌کند؛ فقط از فایل تمرینی استفاده کنید.'),
  AcademyLesson(id:'python',title:'نصب و بررسی Python',goal:'نصب مفسر و اجرای یک عبارت ساده',prerequisites:'اینترنت و مخازن به‌روز',command:'pkg install python\npython --version\npython -c "print(2 + 3)"',explanation:'Python نصب می‌شود، نسخه آن نمایش داده می‌شود و مفسر یک عبارت محاسباتی را اجرا می‌کند.',expectedOutput:'نسخه Python و سپس عدد 5 نمایش داده می‌شود.',safety:'بسته‌ها را از مخازن رسمی Termux نصب کنید و فایل‌های ناشناس را پیش از اجرا بررسی کنید.'),
  AcademyLesson(id:'bash',title:'ساخت نخستین اسکریپت Bash',goal:'ذخیره و اجرای چند دستور در یک فایل',prerequisites:'آشنایی مقدماتی با فایل‌ها',command:"cat > ~/practice/hello.sh <<'EOF'\n#!/data/data/com.termux/files/usr/bin/bash\nset -eu\necho \"My first script\"\nEOF\nchmod +x ~/practice/hello.sh\n~/practice/hello.sh",explanation:'فایل اسکریپت ساخته می‌شود، shebang مفسر را مشخص می‌کند و chmod مجوز اجرا می‌دهد.',expectedOutput:'عبارت My first script چاپ می‌شود.',safety:'پیش از اجرا محتوای اسکریپت را بخوانید؛ این نمونه فقط پیام چاپ می‌کند.'),
];

class LearningProgressStore {
  static const _done='learning.completed.v1', _saved='learning.bookmarked.v1';
  Future<Set<String>> _read(String key) async => (await SharedPreferences.getInstance()).getStringList(key)?.toSet() ?? <String>{};
  Future<Set<String>> completed()=>_read(_done);
  Future<Set<String>> bookmarked()=>_read(_saved);
  Future<void> _write(String key,Set<String> values) async { await (await SharedPreferences.getInstance()).setStringList(key,values.toList()..sort()); }
  Future<void> setCompleted(String id,bool value) async { final s=await completed(); value?s.add(id):s.remove(id); await _write(_done,s); }
  Future<void> setBookmarked(String id,bool value) async { final s=await bookmarked(); value?s.add(id):s.remove(id); await _write(_saved,s); }
}

class LearningPage extends StatefulWidget {
  const LearningPage({super.key,this.store});
  final LearningProgressStore? store;
  @override State<LearningPage> createState()=>_LearningPageState();
}
class _LearningPageState extends State<LearningPage> {
  late final LearningProgressStore store;
  Set<String> done={},saved={};
  bool loading=true,onlySaved=false;
  @override void initState(){super.initState();store=widget.store??LearningProgressStore();_load();}
  Future<void> _load() async { final v=await Future.wait([store.completed(),store.bookmarked()]); if(!mounted)return; setState((){done=v[0];saved=v[1];loading=false;});}
  Future<void> _toggle(AcademyLesson l,{required bool bookmark}) async {final target=bookmark?saved:done;final next=!target.contains(l.id);if(bookmark){await store.setBookmarked(l.id,next);}else{await store.setCompleted(l.id,next);}if(!mounted)return;setState((){next?target.add(l.id):target.remove(l.id);});}
  @override Widget build(BuildContext context){
    if(loading)return const Center(child:CircularProgressIndicator());
    final items=academyLessons.where((l)=>!onlySaved||saved.contains(l.id)).toList();
    final ratio=done.length/academyLessons.length;
    return ListView(padding:const EdgeInsets.all(16),children:[
      Text('مسیر یادگیری Termux',style:Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight:FontWeight.bold)),
      const SizedBox(height:6),const Text('درس‌ها را به ترتیب انجام بده. تکمیل و نشانک‌ها روی همین دستگاه ذخیره می‌شوند.'),
      const SizedBox(height:14),
      Card(child:Padding(padding:const EdgeInsets.all(16),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        Row(children:[const Expanded(child:Text('پیشرفت دوره',style:TextStyle(fontWeight:FontWeight.bold))),Text(done.length.toString()+' از '+academyLessons.length.toString()+' درس')]),
        const SizedBox(height:10),LinearProgressIndicator(value:ratio,minHeight:8),const SizedBox(height:6),Text((ratio*100).round().toString()+'٪ تکمیل شده'),
      ]))),
      const SizedBox(height:12),
      SegmentedButton<bool>(segments:const[ButtonSegment(value:false,label:Text('همه درس‌ها')),ButtonSegment(value:true,label:Text('نشان‌شده‌ها'))],selected:{onlySaved},onSelectionChanged:(v)=>setState(()=>onlySaved=v.first)),
      const SizedBox(height:10),
      if(items.isEmpty)const Padding(padding:EdgeInsets.all(24),child:Center(child:Text('هنوز درسی نشان‌گذاری نشده است.'))),
      for(final l in items)Card(child:ListTile(leading:CircleAvatar(child:done.contains(l.id)?const Icon(Icons.check):Text((academyLessons.indexOf(l)+1).toString())),title:Text(l.title),subtitle:const Text('مبتدی • درس آفلاین'),trailing:Icon(saved.contains(l.id)?Icons.bookmark:Icons.chevron_left),onTap:()=>_open(l))),
    ]);
  }
  void _open(AcademyLesson l){
    showModalBottomSheet<void>(context:context,isScrollControlled:true,showDragHandle:true,builder:(ctx)=>StatefulBuilder(builder:(ctx,refresh)=>SafeArea(child:Padding(padding:const EdgeInsets.fromLTRB(20,8,20,20),child:SingleChildScrollView(child:Column(crossAxisAlignment:CrossAxisAlignment.start,mainAxisSize:MainAxisSize.min,children:[
      Text(l.title,style:Theme.of(ctx).textTheme.titleLarge?.copyWith(fontWeight:FontWeight.bold)),
      _section('هدف درس',l.goal),_section('پیش‌نیاز',l.prerequisites),_section('دستورهای تمرین',l.command,code:true),_section('توضیح عملکرد',l.explanation),_section('خروجی مورد انتظار',l.expectedOutput),_section('نکته ایمنی',l.safety),
      const SizedBox(height:14),Wrap(spacing:8,children:[
        OutlinedButton.icon(onPressed:()async{await _toggle(l,bookmark:true);refresh((){});},icon:Icon(saved.contains(l.id)?Icons.bookmark:Icons.bookmark_border),label:Text(saved.contains(l.id)?'حذف نشانک':'نشان‌گذاری')),
        FilledButton.icon(onPressed:()async{await _toggle(l,bookmark:false);refresh((){});},icon:Icon(done.contains(l.id)?Icons.undo:Icons.check),label:Text(done.contains(l.id)?'لغو تکمیل':'تکمیل درس')),
      ]),
      const SizedBox(height:8),const Text('دستورها فقط برای مطالعه و اجرای آگاهانه کاربر ارائه شده‌اند؛ برنامه آن‌ها را خودکار اجرا نمی‌کند.',style:TextStyle(fontSize:12,color:Colors.black54)),
    ]))))));
  }
  Widget _section(String title,String body,{bool code=false})=>Padding(padding:const EdgeInsets.only(top:12),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
    Text(title,style:const TextStyle(fontWeight:FontWeight.bold)),const SizedBox(height:5),
    if(code)Container(width:double.infinity,padding:const EdgeInsets.all(12),decoration:BoxDecoration(color:const Color(0xFF211B35),borderRadius:BorderRadius.circular(12)),child:SelectableText(body,textDirection:TextDirection.ltr,style:const TextStyle(color:Color(0xFFE7DFF8),fontFamily:'monospace',height:1.5)))
    else Text(body,style:const TextStyle(height:1.6)),
  ]));
}
