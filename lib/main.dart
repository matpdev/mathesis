import 'package:just_do_it/config/app.dart';
import 'package:just_do_it/src/rust/frb_generated.dart';
import 'package:material_ui/material_ui.dart';

Future<void> main() async {
  await RustLib.init();
  runApp(const MyApp());
}
