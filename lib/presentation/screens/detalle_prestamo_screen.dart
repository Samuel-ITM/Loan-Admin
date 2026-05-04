// lib/presentation/screens/detalle_prestamo_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/models/prestamo_model.dart';
import '../../data/models/pago_model.dart';
import '../state/prestamo_notifier.dart';

class DetallePrestamoScreen extends StatelessWidget {
  final PrestamoModel prestamo;

  const DetallePrestamoScreen({Key? key, required this.prestamo}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Detalle del Préstamo')),
      body: Column(
        children: [
          FutureBuilder(
            future: context.read<PrestamoNotifier>()
                .obtenerCliente(prestamo.idCliente),
            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return Text("Cargando...");
              }

              final cliente = snapshot.data;

              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "Cliente: ${cliente?.nombre ?? 'Sin nombre'}",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              );
            },
          ),

          _TarjetaResumen(prestamo: prestamo),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text("Historial de Pagos", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ),
          Expanded(
            child: _ListaPagos(prestamoId: prestamo.id),
          ),
        ],
      ),
      floatingActionButton: prestamo.estado == 'ACTIVO'
          ? FloatingActionButton.extended(
        onPressed: () => _mostrarDialogoPago(context),
        label: Text("Registrar Pago"),
        icon: Icon(Icons.add_card),
      )
          : null,
    );
  }


  void _mostrarDialogoPago(BuildContext context) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Nuevo Abono"),
        content: TextFormField(
          controller: controller,
          decoration: InputDecoration(labelText: "Monto", prefixText: "\$ "),
          keyboardType: TextInputType.number,
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text("Cancelar")),
          ElevatedButton(
              onPressed: () async {
                final monto = double.tryParse(controller.text) ?? 0;
                // RN-04: Validación de monto
                if (monto > prestamo.saldoPendiente) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("El monto supera el saldo")));
                  return;
                }

                final nuevoPago = PagoModel()
                  ..idPrestamo = prestamo.id
                  ..montoPagado = monto
                  ..fechaPago = DateTime.now()
                  ..diasRetraso = 0;

                await context.read<PrestamoNotifier>().abonarAPrestamo(
                    pago: nuevoPago,
                    prestamoId: prestamo.id,
                    nuevoSaldo: prestamo.saldoPendiente - monto
                );

                Navigator.pop(context);
                Navigator.pop(context); // Regresa al dashboard para ver cambios
              },
              child: Text("Confirmar")
          ),
        ],
      ),
    );
  }
}

class _TarjetaResumen extends StatelessWidget {
  final PrestamoModel prestamo;
  const _TarjetaResumen({required this.prestamo});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20),
      color: Colors.blue[50],
      child: Column(
        children: [
          Text("Saldo Pendiente", style: TextStyle(fontSize: 16)),
          Text("\$${prestamo.saldoPendiente.toStringAsFixed(2)}",
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.blue[900])),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _Dato(label: "Monto Inicial", value: "\$${prestamo.montoOriginal}"),
              _Dato(label: "Estado", value: prestamo.estado),
              _Dato(label: "Frecuencia", value: prestamo.frecuenciaPago),
            ],
          )
        ],
      ),
    );
  }
}

class _Dato extends StatelessWidget {
  final String label;
  final String value;
  const _Dato({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(label, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
        Text(value, style: TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }
}

class _ListaPagos extends StatefulWidget {
  final int prestamoId;

  const _ListaPagos({required this.prestamoId});

  @override
  State<_ListaPagos> createState() => _ListaPagosState();
}

class _ListaPagosState extends State<_ListaPagos> {

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<PrestamoNotifier>().cargarPagos(widget.prestamoId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final pagos = context.watch<PrestamoNotifier>().pagos;

    if (pagos.isEmpty) {
      return Center(child: Text("No hay pagos registrados"));
    }

    return ListView.builder(
      itemCount: pagos.length,
      itemBuilder: (context, index) {
        final pago = pagos[index];

        return ListTile(
          title: Text("\$${pago.montoPagado.toStringAsFixed(2)}"),
          subtitle: Text("Fecha: ${pago.fechaPago}"),
        );
      },
    );
  }
}