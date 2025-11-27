import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';

import 'controllers/printers_controller.dart';
import 'pages/printers_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => PrintersController())],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Printers',
        theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
        home: const PrintersPage(),
      ),
    );
  }
}
