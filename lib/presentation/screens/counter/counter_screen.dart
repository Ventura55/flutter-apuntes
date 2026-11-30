import 'package:material_ui/material_ui.dart';

// stles para crear esto automaticamente
class CounterFunctionsScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<CounterFunctionsScreen> createState() => _CounterFunctionsScreenState();
}

class _CounterFunctionsScreenState extends State<CounterFunctionsScreen> {
  int contador = 0;
  String click() { return contador == 1 ? "click" : "clicks"; }
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("CounterScreen", style: TextStyle(color: Colors.white),),
        leading: IconButton(onPressed: (){ setState(() {
          contador = 0;
        }); }, icon: Icon(Icons.accessible_forward_sharp)),
      ),
      body: Center(
        child: Column(                                      // Hacemos una columna donde va a tener dos hijos, que se van a ver en filas diferentes
          mainAxisAlignment: MainAxisAlignment.center,      // Centramos el texto en el medio de la pantalla en Y
          children: [
            FilledButton(onPressed: null, child: Text("CLICK ME")),
            CustomTextRed(text: "$contador", tamano: 100),
            CustomTextRed(text: click(), tamano: 25),
          ],
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          CustomButton(icon: Icons.add, onPressed: () {
            setState(() {
              contador++;
            });
          },),
          CustomButton(icon: Icons.agriculture_sharp, onPressed: () {
            setState(() {
              if (contador == 0) return;
              contador--;
            });
          },),
          CustomButton(icon: Icons.wind_power, onPressed: () {
            setState(() {
              contador--;
            });
          },)
        ],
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

class CustomTextRed extends StatelessWidget {
  const new({
    super.key,
    required this.text,
    required this.tamano
  });

  final String text;
  final double tamano;

  @override
  Widget build(BuildContext context) {
    return Text(text, style: TextStyle(fontSize: tamano, color: Colors.red),);
  }
}

class CustomButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;

  const new({ super.key, required this.icon, required this.onPressed }); 

  @override
  Widget build(BuildContext context) {
    SizedBox(height: 10);
    return FloatingActionButton(
      shape: StadiumBorder(),
      onPressed: onPressed,
      child: Icon(icon),
    );
  }
}