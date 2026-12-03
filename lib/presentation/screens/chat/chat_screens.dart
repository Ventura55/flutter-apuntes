import 'package:flutter_application_1/presentation/widgets/chat/her_message_bubble.dart';
import 'package:flutter_application_1/presentation/widgets/chat/my_message_bubble.dart';
import 'package:material_ui/material_ui.dart';

// Lo hemos creado automaticamente escribiendo stl
class ChatScreens extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: CircleAvatar(
          backgroundImage: NetworkImage("https://imgs.search.brave.com/gYKevic2TX0Iz39q3M9pGKVwYSgc8MyE1OEOiCwMgqY/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly9tZWRp/YTEudGVub3IuY29t/L20vek9OQWd4eC10/aGdBQUFBZC91Z2Fu/ZGEuZ2lm.gif"),
        ),
        title: Text('Mi amor '),
      ),
      body: _ChatView(),
    );
  }
}

class _ChatView extends StatelessWidget {
  const new({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: 50,
                itemBuilder: (context, index)
                {
                  return (index % 2 == 0 ? MyMessageBubble() : HerMessageBubble());
                }
              ),
            ),
          ],
        ),
      ),
    );
  }
}