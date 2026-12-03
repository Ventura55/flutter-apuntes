// Clase para gestionar el tema total de la aplicacion

import 'package:material_ui/material_ui.dart';

const Color _customColor = Color.fromARGB(101, 2, 175, 243);

List<Color> _colorThemes = [
    _customColor,
    Colors.red,
    Colors.teal,
    Colors.yellow,
    Colors.orange,
    Colors.blue,
];


class AppTheme 
{
  final int selectedColor;

  new({this.selectedColor=0})
  :assert(selectedColor>= 0 && selectedColor<=_colorThemes.length-1, 'El color debe estar entre 0 y ${_colorThemes.length-1}');

  ThemeData theme()
  {
    return ThemeData
    (
      //useMaterial3: false, // esto es para ver la raya de arriba para ver como cambia de color
      colorSchemeSeed: _colorThemes[selectedColor],
      //brightness: Brightness.dark // Con el puedes cambiar el tema
    );
  }
}