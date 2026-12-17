import 'package:just_do_it/src/rust/api/logger.dart';
import 'package:material_ui/material_ui.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('flutter_rust_bridge quickstart')),
        body: Center(
          child: ElevatedButton(
            onPressed: () {
              execute(fileName: "app.dart", content: "Oi");
            },
            child: Text("Click"),
          ),
        ),
      ),
    );
  }
}
