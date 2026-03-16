import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Welcome'),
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
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text(widget.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CircleAvatar(radius: 25, child: Icon(Icons.person)),
            const SizedBox(width: 25),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Shiji Easow',
                  style: TextStyle(
                    color: Colors.blue,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text('Flutter Developer', style: TextStyle(color: Colors.grey)),
                Text('3 Years Experience'),
              ],
            ),
            // Padding(
            //   padding: const EdgeInsets.only(bottom: 18),
            //   child: Text(
            //     'Flutter comeback ',
            //     style: TextStyle(fontSize: 24, color: Colors.blue),
            //   ),
            // ),
            //          Container(
            //   padding: EdgeInsets.all(10),
            //   margin: EdgeInsets.symmetric(vertical: 6),
            //   decoration: BoxDecoration(
            //     color: Colors.blue.shade100,
            //     borderRadius: BorderRadius.circular(8),
            //   ),
            //   child: Text("Flutter"),
            // ),
            //           Text('[Dart]'),
            //           Text('[UI Design]'),
          ],
        ),
      ),
    );
  }
}
