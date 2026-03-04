import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/di/injection.dart' as di;
import 'presentation/viewmodels/home_viewmodel.dart';
import 'presentation/pages/home_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  di.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FunDay',
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.white)),
      home: ChangeNotifierProvider.value(
        value: di.sl<HomeViewModel>(),
        child: const HomePage(),
      ),
    );
  }
}
