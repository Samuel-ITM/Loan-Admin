import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/prestamo_notifier.dart';
import '../../data/models/prestamo_model.dart';
import 'detalle_prestamo_screen.dart';

class PrestamosScreen extends StatefulWidget {
  const PrestamosScreen({Key? key}) : super(key: key);

  @override
  State<PrestamosScreen> createState() => _PrestamosScreenState();
}

class _PrestamosScreenState extends State<PrestamosScreen> {
  String filtroEstado = 'TODOS';

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<PrestamoNotifier>().cargarPrestamos();
    });
  }

  // 🎨 Función para color según estado
  Color obtenerColorEstado(String estado) {
    switch (estado) {
      case 'ACTIVO':
        return Colors.blue;
      case 'FINALIZADO':
        return Colors.green;
      case 'MORA':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final notifier = context.watch<PrestamoNotifier>();

    // 🔍 FILTRO
    final listaFiltrada = filtroEstado == 'TODOS'
        ? notifier.prestamos
        : notifier.prestamos
        .where((p) => p.estado == filtroEstado)
        .toList();

    return Scaffold(
      appBar: AppBar(title: Text("Préstamos")),
      body: notifier.isLoading
          ? Center(child: CircularProgressIndicator())
          : notifier.prestamos.isEmpty
          ? Center(child: Text("No hay préstamos"))
          : Column(
        children: [
          // 🔽 Dropdown filtro
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: DropdownButton<String>(
              value: filtroEstado,
              isExpanded: true,
              items: ['TODOS', 'ACTIVO', 'FINALIZADO', 'MORA']
                  .map((e) => DropdownMenuItem(
                value: e,
                child: Text(e),
              ))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  filtroEstado = value!;
                });
              },
            ),
          ),

          // 📋 Lista
          Expanded(
            child: ListView.builder(
              itemCount: listaFiltrada.length,
              itemBuilder: (context, index) {
                final prestamo =
                listaFiltrada[index] as PrestamoModel;

                return Card(
                  color: obtenerColorEstado(prestamo.estado)
                      .withOpacity(0.1),
                  margin: EdgeInsets.symmetric(
                      horizontal: 12, vertical: 6),
                  child: ListTile(
                    // 👇 Cliente async
                    title: FutureBuilder(
                      future: context
                          .read<PrestamoNotifier>()
                          .obtenerCliente(prestamo.idCliente),
                      builder: (context, snapshot) {
                        if (!snapshot.hasData) {
                          return Text("Cargando cliente...");
                        }

                        final cliente = snapshot.data;
                        return Text(
                          "Cliente: ${cliente?.nombre ?? 'Sin nombre'}",
                        );
                      },
                    ),

                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                            "Saldo: \$${prestamo.saldoPendiente.toStringAsFixed(2)}"),
                        Text("Estado: ${prestamo.estado}"),
                      ],
                    ),

                    trailing: Icon(
                      Icons.circle,
                      color:
                      obtenerColorEstado(prestamo.estado),
                    ),

                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              DetallePrestamoScreen(
                                prestamo: prestamo,
                              ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}