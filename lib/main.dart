import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'app.dart';
import 'core/di/injection_container.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox<String>('cache');
  await Hive.openBox<bool>('favorites');
  await Hive.openBox<String>('settings');
  await di.init();
  runApp(const App());
}
