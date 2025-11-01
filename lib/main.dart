import 'package:flutter/material.dart';

void main() {
  runApp(const TasbihApp());
}

class TasbihApp extends StatelessWidget {
  const TasbihApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'مسبحة إلكترونية',
      theme: ThemeData(
        primarySwatch: Colors.teal,
      ),
      home: const TasbihHome(),
    );
  }
}

class TasbihHome extends StatefulWidget {
  const TasbihHome({Key? key}) : super(key: key);

  @override
  State<TasbihHome> createState() => _TasbihHomeState();
}

class _TasbihHomeState extends State<TasbihHome> {
  String _currentPhrase = 'اضغط أحد الأزرار';
  int _count = 0;

  void _press(String phrase) {
    setState(() {
      _currentPhrase = phrase;
      _count += 1;
    });
  }

  void _reset() {
    setState(() {
      _currentPhrase = 'اضغط أحد الأزرار';
      _count = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('مسبحة إلكترونية'),
        actions: [
          IconButton(
            tooltip: 'إعادة ضبط',
            onPressed: _reset,
            icon: const Icon(Icons.refresh),
          )
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.grey.shade100,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    )
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      _currentPhrase,
                      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'العدد: $_count',
                      style: const TextStyle(fontSize: 20),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              Wrap(
                spacing: 12,
                runSpacing: 12,
                alignment: WrapAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () => _press('سبحان الله'),
                    child: const Padding(
                      padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                      child: Text('سبحان الله', style: TextStyle(fontSize: 18)),
                    ),
                  ),

                  ElevatedButton(
                    onPressed: () => _press('الحمدلله'),
                    child: const Padding(
                      padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                      child: Text('الحمدلله', style: TextStyle(fontSize: 18)),
                    ),
                  ),

                  ElevatedButton(
                    onPressed: () => _press('الله اكبر'),
                    child: const Padding(
                      padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                      child: Text('الله اكبر', style: TextStyle(fontSize: 18)),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              Text(
                'اضغط أي زر لعرض الذكر وزيادة العداد',
                style: TextStyle(color: Colors.grey.shade600),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
