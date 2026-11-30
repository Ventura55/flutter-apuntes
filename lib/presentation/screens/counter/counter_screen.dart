import 'package:material_ui/material_ui.dart';

// stles para crear esto automaticamente
class CounterScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("CounterScreen", style: TextStyle(color: Colors.white),),
      ),
      body: Center(
        child: Column(                                      // Hacemos una columna donde va a tener dos hijos, que se van a ver en filas diferentes
          mainAxisAlignment: MainAxisAlignment.center,      // Centramos el texto en el medio de la pantalla en Y
          children: [
            FilledButton(onPressed: (){}, child: Text("CLICK ME")),
            Text("Hola mundo", style: TextStyle(fontSize: 100, color: Colors.red),),
            Text("Adios")
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton
      (
        onPressed: (){},
        child: const Icon(Icons.add),
      ),
    );
  }

  /*
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text("Hola mundo"),),
    );
  }
  */

  /*
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
  */
}
