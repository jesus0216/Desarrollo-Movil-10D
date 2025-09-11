import 'package:flutter/material.dart';
import 'package:aplicacion_pipe/Student.dart';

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
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 27, 95, 31)),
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
  int _counter = 0;

  List<String> lista = ["Eliel", "David", "Maria"];
  List<String> filteredList = [];

  final Student student = Student(name: "Felipe", enrollment: "20223tn164");

  final TextEditingController _txNameCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    filteredList = List.from(lista);
  }

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  void _decrementCounter() {
    setState(() {
      if (_counter > 0) {
        _counter--;
      }
    });
  }

  void addStudent() {
    final name = _txNameCtrl.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all data")),
      );
      return;
    }
    setState(() {
      lista.add(name);
      filteredList.add(name);
    });
    _txNameCtrl.clear();
  }

  void filterStudents(String query) {
    final filtered = lista.where((student) {
      return student.toLowerCase().contains(query.toLowerCase());
    }).toList();

    setState(() {
      filteredList = filtered;
    });
  }

  Widget getStudents() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 14),
        const Text("Student List: "),
        const SizedBox(height: 10),
        ...filteredList.map((n) => Text("- $n")).toList(),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              const Text('You have pushed the button this many times:'),
              Text(
                '$_counter',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 20),

              // Lista de estudiantes
              getStudents(),

              const SizedBox(height: 20),

              // Input para buscar y agregar
              TextField(
                controller: _txNameCtrl,
                onChanged: (value) {
                  filterStudents(value);
                },
                decoration: const InputDecoration(
                  labelText: 'Search or Add Student',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),
              ElevatedButton(
                onPressed: addStudent,
                child: const Text("Add Student"),
              ),
              const SizedBox(height: 20),

              // Datos del Student.dart
              const Text("Student Data: "),
              const SizedBox(height: 15),
              Text("Name: ${student.name}"),
              const SizedBox(height: 5),
              Text("Enrollment: ${student.enrollment}"),
            ],
          ),
        ),
      ),

      
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: _decrementCounter,
            tooltip: 'Decrement',
            child: const Icon(Icons.remove),
          ),
          const SizedBox(width: 16),
          FloatingActionButton(
            onPressed: _incrementCounter,
            tooltip: 'Increment',
            child: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
