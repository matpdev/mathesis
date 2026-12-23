import 'package:just_do_it/src/rust/api/search_engine.dart';
import 'package:just_do_it/extensions/search_result_ext.dart';
import 'package:just_do_it/src/rust/models/search_result.dart';
import 'package:material_ui/material_ui.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  TextEditingController? controller;
  String content = "";

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('flutter_rust_bridge quickstart')),
        body: SingleChildScrollView(
          child: Column(
            spacing: 20,
            children: [
              TextFormField(controller: controller),
              ElevatedButton(
                onPressed: () async {
                  SearchResult result = await SearchEngine.searchDocuments(
                    query: controller?.text ?? "",
                  );

                  setState(() {
                    content = result.toDebugString();
                  });
                },
                child: Text(
                  "CLICK",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                ),
              ),
              Text(content),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    controller = TextEditingController();
  }
}
