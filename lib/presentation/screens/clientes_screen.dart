// lib/presentation/screens/clientes_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/cliente_notifier.dart';
import 'registro_prestamo_screen.dart';

class ClientesScreen extends StatefulWidget {
  @override
  _ClientesScreenState createState() => _ClientesScreenState();
}

class _ClientesScreenState extends State<ClientesScreen> {
  @override
  void initState() {
    super.initState();
    // Carga los clientes al abrir la pantalla
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ClienteNotifier>().cargarClientes();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Mis Clientes'),
        backgroundColor: Colors.blue[800],
      ),
      body: Consumer<ClienteNotifier>(
        builder: (context, notifier, child) {
          if (notifier.clientes.isEmpty) {
            return Center(child: Text('No hay clientes registrados.'));
          }

          return ListView.builder(
            itemCount: notifier.clientes.length,
            itemBuilder: (context, index) {
              final cliente = notifier.clientes[index];
              return Card(
                margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.blue[100],
                    child: Text(cliente.nombre[0].toUpperCase()),
                  ),
                  title: Text(cliente.nombre, style: TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text('ID: ${cliente.identificacion} | Tel: ${cliente.telefono}'),
                  trailing: IconButton(
                    icon: Icon(Icons.money, color: Colors.green),
                    tooltip: 'Crear Préstamo',
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => RegistroPrestamoScreen(clienteId: cliente.id, nombreCliente: cliente.nombre),
                        ),
                      );
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}