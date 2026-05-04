// lib/presentation/screens/registro_prestamo_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../domain/use_cases/prestamo_factory.dart';
import '../state/prestamo_notifier.dart';

class RegistroPrestamoScreen extends StatefulWidget {
  final int clienteId;
  final String nombreCliente;

  const RegistroPrestamoScreen({Key? key, required this.clienteId, required this.nombreCliente}) : super(key: key);

  @override
  _RegistroPrestamoScreenState createState() => _RegistroPrestamoScreenState();
}

class _RegistroPrestamoScreenState extends State<RegistroPrestamoScreen> {
  final _formKey = GlobalKey<FormState>();
  final _montoController = TextEditingController();
  final _tasaController = TextEditingController();
  String _frecuenciaSeleccionada = 'Mensual';

  final List<String> _frecuencias = ['Semanal', 'Quincenal', 'Mensual'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Nuevo Préstamo'),
        backgroundColor: Colors.green[700],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              Text('Cliente: ${widget.nombreCliente}', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              SizedBox(height: 20),
              TextFormField(
                controller: _montoController,
                decoration: InputDecoration(labelText: 'Monto a Prestar (\$)'),
                keyboardType: TextInputType.number,
                validator: (value) => value!.isEmpty ? 'Ingrese el monto' : null,
              ),
              SizedBox(height: 15),
              TextFormField(
                controller: _tasaController,
                decoration: InputDecoration(labelText: 'Tasa de Interés (%)'),
                keyboardType: TextInputType.number,
                validator: (value) => value!.isEmpty ? 'Ingrese la tasa' : null,
              ),
              SizedBox(height: 15),
              DropdownButtonFormField<String>(
                value: _frecuenciaSeleccionada,
                decoration: InputDecoration(labelText: 'Frecuencia de Pago'),
                items: _frecuencias.map((String freq) {
                  return DropdownMenuItem<String>(value: freq, child: Text(freq));
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    _frecuenciaSeleccionada = newValue!;
                  });
                },
              ),
              SizedBox(height: 30),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green[700], padding: EdgeInsets.symmetric(vertical: 15)),
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    try {
                      // 1. Usamos el Factory Pattern para crear la entidad de negocio pura
                      final nuevoPrestamo = PrestamoFactory.crearPrestamo(
                        id: DateTime.now().microsecondsSinceEpoch,
                        idCliente: widget.clienteId,
                        monto: double.parse(_montoController.text),
                        tasaInteres: double.parse(_tasaController.text),
                        //tipoInteres: 'SIMPLE',
                        frecuenciaPago: _frecuenciaSeleccionada
                      );

                      // 2. Usamos el Notifier para guardar en la base de datos (Repository)
                      await context.read<PrestamoNotifier>().registrarNuevoPrestamo(nuevoPrestamo);

                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Préstamo creado con éxito')));
                      Navigator.pop(context); // Regresa a la lista de clientes
                    } catch (e) {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: ${e.toString()}'), backgroundColor: Colors.red));
                    }
                  }
                },
                child: Text('Guardar Préstamo', style: TextStyle(color: Colors.white, fontSize: 16)),
              )
            ],
          ),
        ),
      ),
    );
  }
}