import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Exemplo2Page extends StatefulWidget {
  const Exemplo2Page({super.key});

  @override
  State<Exemplo2Page> createState() => _Exemplo2PageState();
}

class _Exemplo2PageState extends State<Exemplo2Page> {
  late SharedPreferences _prefs;
  bool _darkMode = false;

  @override
  void initState() {
    super.initState();
    _loadPreferences();
  }

  void _loadPreferences() async {
    _prefs = await SharedPreferences.getInstance();
    setState(() {
      _darkMode = _prefs.getBool("darkMode") ?? false;
    });
  }

  void savePreferences(bool value) async {
    setState(() {
      _darkMode = value;
    });
    await _prefs.setBool("darkMode", _darkMode);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _darkMode ? Colors.black : Colors.white,
      appBar: AppBar(
        title: Text("Modo escuro shared preferences"),
        centerTitle: true,
        backgroundColor: _darkMode ? Colors.grey[900] : null,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Tema Atual: ${_darkMode ? "Escuro" : "Claro"}",
              style: TextStyle(
                fontSize: 20,
                color: _darkMode ? Colors.white : Colors.black,
              ),
            ),
            Switch(
              value: _darkMode,
              onChanged: (value) => savePreferences(value),
            )
          ],
        ),
      ),
    );
  }
}
