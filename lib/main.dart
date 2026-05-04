// lib/main.dart
import 'package:flutter/material.dart';
import 'package:loan_admin/presentation/state/cliente_notifier.dart';
import 'package:provider/provider.dart';
import 'core/database/isar_service.dart';
import 'data/repositories/cliente_repository.dart';
import 'data/repositories/prestamo_repository.dart';
import 'presentation/state/prestamo_notifier.dart';
import 'presentation/screens/dashboard_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializamos la base de datos (Patrón Singleton)
  await IsarService.getInstance();

  runApp(
    MultiProvider(
        providers: [
          // Repositorios
          Provider<IPrestamoRepository>(create: (_) => PrestamoRepositoryImpl()),
          Provider<IClienteRepository>(create: (_) => ClienteRepositoryImpl()),

          // Notifiers (Estados)
          ChangeNotifierProxyProvider<IPrestamoRepository, PrestamoNotifier>(
            create: (context) => PrestamoNotifier(context.read<IPrestamoRepository>()),
            update: (_, repository, previous) => previous ?? PrestamoNotifier(repository),
          ),
          ChangeNotifierProxyProvider<IClienteRepository, ClienteNotifier>(
            create: (context) => ClienteNotifier(context.read<IClienteRepository>()),
            update: (_, repository, previous) => previous ?? ClienteNotifier(repository),
          ),
        ],
        child: MyApp(),
      ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Gestión de Préstamos',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: DashboardScreen(), // Tu pantalla inicial
    );
  }
}