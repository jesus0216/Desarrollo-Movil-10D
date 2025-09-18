import 'package:flutter/material.dart';
import 'Worker.dart';

class WorkerApp extends StatefulWidget {
  @override
  _WorkerAppState createState() => _WorkerAppState();
}

class _WorkerAppState extends State<WorkerApp> {
  final List<Worker> workers = []; 

  final TextEditingController idController = TextEditingController();
  final TextEditingController nombreController = TextEditingController();
  final TextEditingController apellidosController = TextEditingController();
  final TextEditingController edadController = TextEditingController();

  void addWorker() {
    final id = int.tryParse(idController.text);
    final nombre = nombreController.text;
    final apellidos = apellidosController.text;
    final edad = int.tryParse(edadController.text);

    if (id == null || nombre.isEmpty || apellidos.isEmpty || edad == null || edad < 18) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Por favor, completa todos los campos correctamente (edad >= 18).")),
      );
      return;
    }

    if (workers.any((worker) => worker.id == id)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Ya existe un trabajador con este ID.")),
      );
      return;
    }

    setState(() {
      workers.add(Worker(id: id, nombre: nombre, apellidos: apellidos, edad: edad));
    });

    idController.clear();
    nombreController.clear();
    apellidosController.clear();
    edadController.clear();
  }

  void removeLastWorker() {
    if (workers.isNotEmpty) {
      setState(() {
        workers.removeLast();
      });
    }
  }

  Widget getWorkers() {
    if (workers.isEmpty) {
      return const Text("No hay trabajadores registrados.");
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 14),
        const Text("Lista de Trabajadores: "),
        const SizedBox(height: 10),
        ...workers.map((worker) => Text(
              "- [${worker.id}] ${worker.nombre} ${worker.apellidos}, Edad: ${worker.edad}",
            )),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Registro de Trabajadores"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: idController,
                decoration: const InputDecoration(labelText: "ID del trabajador"),
                keyboardType: TextInputType.number,
              ),
              TextField(
                controller: nombreController,
                decoration: const InputDecoration(labelText: "Nombre"),
              ),
              TextField(
                controller: apellidosController,
                decoration: const InputDecoration(labelText: "Apellidos"),
              ),
              TextField(
                controller: edadController,
                decoration: const InputDecoration(labelText: "Edad"),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: addWorker,
                child: const Text("Agregar Trabajador"),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: removeLastWorker,
                child: const Text("Eliminar Último Trabajador"),
              ),
              const SizedBox(height: 20),
              getWorkers(),
            ],
          ),
        ),
      ),
    );
  }
}
