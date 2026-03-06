import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'viewmodels/contact_viewmodel.dart';
import 'views/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // Instanciamos el ViewModel y cargamos los contactos al arrancar la app
        ChangeNotifierProvider(create: (_) => ContactViewModel()..loadContacts()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Gestor de Contactos',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          useMaterial3: true,
          

        ),
        home: const HomeScreen(),
      ),
    );
  }
}