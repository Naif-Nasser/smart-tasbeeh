import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'المسبحه الذكية',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'المسبحه الذكية'),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int subhanallahCount = 0;
  int alhamdulillahCount = 0;
  int allahuAkbarCount = 0;

  void incrementCounter(String type) {
    setState(() {
      if (type == 'subhanallah' && subhanallahCount < 33) {
        subhanallahCount++;
      } else if (type == 'alhamdulillah' && alhamdulillahCount < 33) {
        alhamdulillahCount++;
      } else if (type == 'allahuakbar' && allahuAkbarCount < 33) {
        allahuAkbarCount++;
      }
    });
  }

  void resetAllCounters() {
    setState(() {
      subhanallahCount = 0;
      alhamdulillahCount = 0;
      allahuAkbarCount = 0;
    });
  }

  Widget buildTasbeehCard(String label, int count, String type) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              label,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () => incrementCounter(type),
                  child: const Icon(Icons.add),
                ),
                const SizedBox(width: 20),
                Text(
                  '$count / 33',
                  style: const TextStyle(fontSize: 20),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        centerTitle: true,
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: [
                buildTasbeehCard('سبحان الله', subhanallahCount, 'subhanallah'),
                buildTasbeehCard('الحمد لله', alhamdulillahCount, 'alhamdulillah'),
                buildTasbeehCard('الله أكبر', allahuAkbarCount, 'allahuakbar'),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton.icon(
              onPressed: resetAllCounters,
              icon: const Icon(Icons.refresh),
              label: const Text('تصفير الكل'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
