import 'package:just_do_it/src/rust/api/search_engine.dart';
import 'package:just_do_it/src/rust/models/search_result.dart';
import 'package:material_ui/material_ui.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('flutter_rust_bridge quickstart')),
        body: Center(
          child: Column(
            children: [
              TextFormField(controller: controller),
              ElevatedButton(
                onPressed: () async {
                  SearchResult result = await SearchEngine.searchDocuments(
                    query: controller?.text ?? "",
                  );

                  print(result.ToString());
                },
                child: Text("Click"),
              ),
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

extension ResultLogging on SearchResult {
  String ToString() {
    print(query);
    print(results.toString());
    return "query:$query,${results.map((e) => e.ToString()).join(",")}";
  }
}

extension ResultLoggingContent on Content {
  String ToString() {
    return "template:$template,title:$title,content:$content,url:$url,imgSrc:$imgSrc,score:$score,iframeSrc:$iframeSrc,audioSrc:$audioSrc,thumbnail:$thumbnail,publishedDate:$publishedDate,pubdate:$pubdate,length:$length,views:$views,author:$author,metadata:$metadata,priority:$priority,openGroup:$openGroup,closeGroup:$closeGroup,positions:$positions,category:$category,engine:$engine";
  }
}
