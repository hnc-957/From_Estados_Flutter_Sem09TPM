import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider<RegistroData>(
      create: (context) => RegistroData(),
      builder: (context, child) => const MaterialApp(
        home: RegistroPage(),
        debugShowCheckedModeBanner: false,
      ),
    ),
  );
}

class RegistroData extends ChangeNotifier {
  String _nombre = '';
  String _apellido = '';
  String _email = '';

  String get nombre => _nombre;
  String get apellido => _apellido;
  String get email => _email;

  void updateNombre(String value) {
    _nombre = value;
    notifyListeners();
  }

  void updateApellido(String value) {
    _apellido = value;
    notifyListeners();
  }

  void updateEmail(String value) {
    _email = value;
    notifyListeners();
  }
}

class RegistroPage extends StatefulWidget {
  const RegistroPage({super.key});

  @override
  State<RegistroPage> createState() => _RegistroPageState();
}

class _RegistroPageState extends State<RegistroPage> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final data = Provider.of<RegistroData>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Formulario de Registro'),
        elevation: 2,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Nombre',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person_outline),
                ),
                onChanged: data.updateNombre,
                validator: (value) => (value?.length ?? 0) < 3 ? 'Mínimo 3 caracteres' : null,
              ),
              const SizedBox(height: 20),
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Apellido',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.badge_outlined),
                ),
                onChanged: data.updateApellido,
                validator: (value) => (value?.length ?? 0) < 3 ? 'Mínimo 3 caracteres' : null,
              ),
              const SizedBox(height: 20),
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Correo Electrónico',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.email_outlined),
                ),
                keyboardType: TextInputType.emailAddress,
                onChanged: data.updateEmail,
                validator: (value) => !(value?.contains('@') ?? false) ? 'Ingrese un email    válido' : null,
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Bienvenido ${data.nombre} ${data.apellido}'),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    }
                  },
                  icon: const Icon(Icons.check_circle_outline),
                  label: const Text('Registrar Usuario'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}