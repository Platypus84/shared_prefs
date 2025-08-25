import 'package:flutter/material.dart';
import 'package:shared_prefs/prefs.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initSharedPrefs();

  runApp(MainApp());
}

class MainApp extends StatefulWidget {
  MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  final TextEditingController _textController = TextEditingController();
  late String? _text;
  late bool _darkMode;
  late ThemeMode _themeMode;

  Future<void> _safeValue() async {
    await saveText('text', _textController.text);

    setState(() {
      _text = loadText('text');
      _textController.clear();
    });
  }

  Future<void> _toggleDarkMode(value) async {
    await setAppMode('darkmode', value);
    setState(() {
      _darkMode = !_darkMode;
      _themeMode = _darkMode ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  void initState() {
    super.initState();
    _text = loadText('text');
    _darkMode = getAppMode('darkmode');
    _themeMode = _darkMode ? ThemeMode.dark : ThemeMode.light;
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: _themeMode,
      home: Scaffold(
        appBar: AppBar(title: Text('Shared Prefs Aufgabe')),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Text('Gib deinen Namen ein und drücke auf "Speichern":'),
                TextField(controller: _textController),
                SizedBox(height: 32),
                Text(_text!, style: TextStyle(fontSize: 24)),
                SizedBox(height: 32),
                FilledButton(onPressed: _safeValue, child: Text('Speichern')),
                SizedBox(height: 64),
                Text('Dark Mode'),
                Switch(
                  value: _darkMode ?? false,
                  onChanged: (darkmode) {
                    _toggleDarkMode(darkmode);
                  },
                ),
                SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
