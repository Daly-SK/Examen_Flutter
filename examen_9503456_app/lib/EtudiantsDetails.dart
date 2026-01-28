import 'package:examen_9503456_app/Etudiants.dart';
import 'package:flutter/material.dart';

class Etudiantsdetails extends StatelessWidget {
  const Etudiantsdetails({super.key, required this.etudiants});
  final Etudiants etudiants;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text(etudiants.nom)),
    );
  }
}
