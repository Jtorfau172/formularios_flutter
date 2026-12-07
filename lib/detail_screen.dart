import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  final String puestoTrabajo;
  final bool remoto;
  final bool flutter;
  final bool android;
  final bool ios;
  final int salarioMin;
  final int salarioMax;

  const DetailScreen({
    super.key,
    required this.puestoTrabajo,
    required this.remoto,
    required this.flutter,
    required this.android,
    required this.ios,
    required this.salarioMin,
    required this.salarioMax,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SEPE'),
        centerTitle: true,
        backgroundColor: Colors.lightBlue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.lightBlue,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                puestoTrabajo, // 1º: el texto
                style: const TextStyle(
                  // 2º: el estilo
                  color: Colors.white,
                  fontSize: 18,
                ), // cierra TextStyle
              ), // cierra Text → coma, es un hijo de la lista
              Text(
                remoto ? '100% Remoto' : 'Presencial',
                style: const TextStyle(color: Colors.white, fontSize: 18),
              ),
              Text(
                'Experiencia en: ${experiencia()}',
                style: const TextStyle(color: Colors.white, fontSize: 18),
              ),
              Text(
                'Salario: ${salarioMin}k a ${salarioMax}k',
                style: const TextStyle(color: Colors.white, fontSize: 18),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String experiencia() {
    List<String> lista = [];
    if (flutter) {
      lista.add('Flutter');
    }
    if (android) {
      lista.add('Android');
    }
    if (ios) {
      lista.add('iOS');
    }
    return lista.join(', ');
  }
}
