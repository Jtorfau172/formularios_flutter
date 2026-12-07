import 'package:flutter/material.dart';
import 'detail_screen.dart';

class JobFormScreen extends StatefulWidget {
  const JobFormScreen({super.key});

  @override
  State<JobFormScreen> createState() => _JobFormScreenState();
}

class _JobFormScreenState extends State<JobFormScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _remote = false;
  bool _flutter = false;
  bool _android = false;
  bool _ios = false;
  RangeValues _salario = const RangeValues(20, 30);
  TextEditingController jobTitleCtrl = TextEditingController();

  @override
  void dispose() {
    jobTitleCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SEPE'),
        centerTitle: true,
        backgroundColor: Colors.lightBlue,
        foregroundColor: Colors.white,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(22),
          children: [
            TextFormField(
              controller: jobTitleCtrl,
              decoration: const InputDecoration(labelText: 'Puesto de trabajo'),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'No puede estar vacio';
                }
                return null;
              },
            ),
            SwitchListTile(
              title: const Text('Trabajo remoto'),
              value: _remote,
              onChanged: (value) {
                setState(() {
                  _remote = value;
                });
              },
            ),
            const Divider(),
            Center(child: Text('Experiencia')),
            CheckboxListTile(
              title: const Text('Android'),
              value: _android,
              onChanged: (bool? value) {
                setState(() {
                  _android = value!;
                });
              },
            ),
            CheckboxListTile(
              title: const Text('IOS'),
              value: _ios,
              onChanged: (bool? value) {
                setState(() {
                  _ios = value!;
                });
              },
            ),
            CheckboxListTile(
              title: const Text('Flutter'),
              value: _flutter,
              onChanged: (bool? value) {
                setState(() {
                  _flutter = value!;
                });
              },
            ),
            const Center(child: Text('Salario')),
            RangeSlider(
              values: _salario,
              min: 0,
              max: 100,
              divisions: 10,
              labels: RangeLabels(
                _salario.start.round().toString(),
                _salario.end.round().toString(),
              ),
              onChanged: (values) {
                setState(() {
                  _salario = values;
                });
              },
            ),
            const SizedBox(height: 24),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  bool formularioOk = _formKey.currentState!.validate();
                  bool ningunaMarcada = !(_flutter || _android || _ios);

                  if (ningunaMarcada) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Debes marcar al menos una tecnología'),
                      ),
                    );
                  } else if (formularioOk) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailScreen(
                          puestoTrabajo: jobTitleCtrl.text,
                          remoto: _remote,
                          flutter: _flutter,
                          android: _android,
                          ios: _ios,
                          salarioMin: _salario.start.round(),
                          salarioMax: _salario.end.round(),
                        ),
                      ),
                    );
                  }
                },
                child: const Text('Ver detalles'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
