// https://github.com/Klerith/flutter-yes-no-app enlace de apuntes del curso de flutter

import 'package:flutter_application_1/config/theme/app_theme.dart';
import 'package:flutter_application_1/presentation/screens/chat/chat_screens.dart';
import 'package:material_ui/material_ui.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Material App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme(selectedColor: 0).theme(),
      home: ChatScreens(),
    );
  }
}


// Ejercicio para la clase app_theme
/* import 'package:flutter_application_1/config/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme(selectedColor: 2).theme(), // Enganchamos este theme con la clase AppTheme del archivi app_theme
      debugShowCheckedModeBanner: false,
      title: 'Material App',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Material App Bar'),
        ),
        body: FilledButton.tonal( // Creamos un boton sin ninguna funcion
          onPressed: (){}, 
          child: Text("Click Me!!!")
          )
        ),
      );
  }
}
 */


// Dia 31 vemos bastantes cosas con la clase counter_screen.dart y la clase CounterFunctionsScreen que se encuentra en el archivo counter_screen.dart

/* import 'package:material_ui/material_ui.dart'; // implementa clases, funciones y componentes que contiene tu archivo Dart
import 'package:flutter_application_1/presentation/screens/counter/counter_screen.dart'; // Importamos la clase creada

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Quita el  debug que sale en pantalla arriba a la derecha
      theme: ThemeData(
        useMaterial3: false,
        //colorScheme: Colors.red
        colorSchemeSeed: Colors.red // Toda la paleta de colores se basa en el rojo
      ),
      home: CounterFunctionsScreen() //Llama a la clase del archivo counter_screen que se importa anteriormente
    );
  }

} */


// Poniendo mateapp nos generara este código automaticamente
/* @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Material App',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Material App Bar'),
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center, 
          children: [
            Row(
              children: const [
                Expanded(child: Text("Hola", style: TextStyle(fontSize: 20),))
              ],
            )
          ],
        ),
      ),
    );
  } */
  /*
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text("Hola mundo")),  // Center hace que se vaya al medio en 
    );
  }
  */
  /*
  @override
  Widget build(BuildContext context) // El build es para imprimir en pantalla 
  {
    return MaterialApp
    (
      home: Scaffold(
        appBar: AppBar(title: const Text("Sample code"),) ,
        body: Center(child: Text("hola mundo")),
        floatingActionButton: FloatingActionButton(
          onPressed: (){},
          tooltip: "Increment Counter",
          child: const Icon(Icons.add),
        )
      )
    );
  }
  */
