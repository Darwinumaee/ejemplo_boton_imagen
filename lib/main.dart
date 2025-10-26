import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Formulario con Imagen"),
        ),
        body: MyForm(),
      ),
    );
  }
}

class MyForm extends StatefulWidget {
  @override
  _MyFormState createState() => _MyFormState();
}

class _MyFormState extends State<MyForm> {
  String _url = "";
  bool _isValidUrl = false;

  void _openimage() {
    setState(() {
      _isValidUrl =
          _url.isNotEmpty && Uri.tryParse(_url)?.hasAbsolutePath == true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextField(
            onChanged: (text) {
              setState(() {
                _url = text;
              });
            },
            decoration: InputDecoration(
              labelText: 'Ingresa la URL de la imagen',
              border: OutlineInputBorder(),
            ),
          ),
          SizedBox(height: 20),

          ElevatedButton(
            onPressed: _openimage,
            child: Text('Abrir imagen'),
          ),
          SizedBox(height: 20),

          //Para mostrar la imagen
          _isValidUrl
              ? Image.network(
                  _url,
                  errorBuilder: (context, error, StackTrace) {
                    return Text(
                        'No se pudo cargar la imagen, Verifica la URL.');
                  },
                )
              : Container()
        ],
      ),
    );
  }
}
