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
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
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



  var _counter = 30.0;
  double myFontSize = 30.0;
  final double maxFontSize = 100.0;




  void _increment(){
    setState(() {
      if (myFontSize <= maxFontSize - 1) {
        myFontSize++;
        _counter++;
      }
    });



    //_incrementFontSize();
    //_incrementCounter();
  }

  void _incrementFontSize() {
    setState(() {
      if (myFontSize <= maxFontSize - 1) {
        myFontSize++;
      }
    });
  }

  void _incrementCounter() {
    setState(() {
      if (_counter <= maxFontSize - 1) {
        _counter++;
      }
    });
  }

  void setNewFontSize(double value) {
    setState(() {
      myFontSize = value;
      _counter = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [


            Text(
              'You have pushed the button this many times:',
              style: TextStyle(fontSize: myFontSize),
            ),
            Text(
              '$myFontSize'' and the counter is ''$_counter',
              style: TextStyle(fontSize: myFontSize),
            ),

            Slider(
              min: 10.0,
              max: maxFontSize,
              value: myFontSize,
              onChanged: setNewFontSize,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _increment,
        tooltip: 'Increase Font Size',
        child: const Icon(Icons.add),
      ),
    );
  }
}
