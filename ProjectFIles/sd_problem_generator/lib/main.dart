import 'package:flutter/material.dart';
import 'package:sd_problem_generator/problem_generator_page.dart';
import 'package:sd_problem_generator/problem_generator.dart';
import 'package:sd_problem_generator/problem_randomizer.dart';
import 'package:sd_problem_generator/problem_manager.dart';
import 'package:sd_problem_generator/problem_repository.dart';
import 'package:sd_problem_generator/ollama_manager.dart';

Future<void> main() async{
  WidgetsFlutterBinding.ensureInitialized();

  final repository = ProblemRepository();

  await repository.loadProblems();

  final ollama = OllamaManager();

  final manager = ProblemManager(
    generator: ProblemGenerator(
      ollama,
      repository,
    ),
    randomizer: ProblemRandomizer(
      repository,
    ),
  );

  runApp(MyApp(manager: manager,));
}

class MyApp extends StatelessWidget {
  final ProblemManager manager;

  const MyApp({super.key,required this.manager,});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SD Problem Generator',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: .fromSeed(seedColor: Colors.blue),
      ),
      home: MyHomePage(title: 'Flutter Demo Home Page', manager: manager,),
    );
  }
}

class MyHomePage extends StatefulWidget {
  final String title;
  final ProblemManager manager;
  const MyHomePage({super.key, required this.title, required this.manager,});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: Center(
        // Center is a layout widget. It takes a single child and positions it
        // in the middle of the parent.
        child: Column(
          // Column is also a layout widget. It takes a list of children and
          // arranges them vertically. By default, it sizes itself to fit its
          // children horizontally, and tries to be as tall as its parent.
          //
          // Column has various properties to control how it sizes itself and
          // how it positions its children. Here we use mainAxisAlignment to
          // center the children vertically; the main axis here is the vertical
          // axis because Columns are vertical (the cross axis would be
          // horizontal).
          //
          // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
          // action in the IDE, or press "p" in the console), to see the
          // wireframe for each widget.
          mainAxisAlignment: .center,
          children: [
            const Text('Welcome to the CSE Software Design Problem Generator. To begin, select either Practice Problem Randomizer, or Practice Problem Generator by the buttons below.',
                textAlign: TextAlign.center,          // Aligns text to the center
              ),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,       // Button background color
                  foregroundColor: Colors.white,      // Text and icon color
                ),
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => ProblemRandomizerPage(manager: widget.manager,)));
                },
              child: const Text('Practice Problem Randomizer'),
              ),
              const SizedBox(height: 16), // Adds space between the buttons
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,       // Button background color
                  foregroundColor: Colors.white,      // Text and icon color
                ),
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => ProblemGeneratorPage(manager: widget.manager,)));
                },
                child: const Text('Practice Problem Generator'),
              ),
          ],
        ),
      ),
    );
  }
}
