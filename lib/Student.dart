import 'package:aplicacion_pipe/Person.dart';
class Student extends Person {
  
  String enrollment;

  Student({required String name, required this.enrollment}) : super(name);
}
