import 'package:material_ui/material_ui.dart';

class HerMessageBubble extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            color: colors.secondary,
            borderRadius: BorderRadius.circular(20)
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Text('hola mundo', style: TextStyle(color: Colors.white),),
          ),
        ),
        SizedBox(height: 5,),
        _ImageBubble(),
        SizedBox(height: 10,)
      ],
    );
  }
}

class _ImageBubble extends StatelessWidget
{
  @override
  Widget build(BuildContext context) 
  {
    return ClipRRect
    (
      borderRadius: BorderRadiusGeometry.circular(120),
      child: Image.network("https://imgs.search.brave.com/GZkLv1wnh527uucc2OjzC4PpiMMsq5_AVAp6T6Z9kho/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly9tZWRp/YS50ZW5vci5jb20v/N2huLTVNVFVQclVB/QUFBbS9jYXQtdG9u/Z3VlLWRyYXdpbmct/dGlrdG9rLWdpZi53/ZWJw", 
      webHtmlElementStrategy: WebHtmlElementStrategy.prefer,
      fit: BoxFit.cover,
      )
    );
  }
  
}