import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: RegistroEstudiantes(),
    );
  }
}

class RegistroEstudiantes extends StatefulWidget {
  const RegistroEstudiantes({super.key});

  @override
  State<RegistroEstudiantes> createState() => _RegistroEstudiantesState();
}

class _RegistroEstudiantesState extends State<RegistroEstudiantes> {
  final txtNombre = TextEditingController();
  final txtCuenta = TextEditingController();
  final txtCarrera = TextEditingController();

  List<String> estudiantes = [];

  void agregarEstudiante() {
    setState(() {
      //actualiza el estado del widget
      estudiantes.add(
        {
              "nombre": txtNombre.text,
              "cuenta": txtCuenta.text,
              "carrera": txtCarrera.text,
            }
            as String,
      ); //limpiar los camppos de textos
      txtNombre.clear();
      txtCuenta.clear();
      txtCarrera.clear();
    });
  }

  @override
  Widget build(BuildContext context) {}
  
}