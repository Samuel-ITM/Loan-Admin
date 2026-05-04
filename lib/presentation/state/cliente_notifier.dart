// lib/presentation/state/cliente_notifier.dart
import 'package:flutter/material.dart';
import '../../data/models/cliente_model.dart';
import '../../data/repositories/cliente_repository.dart';

class ClienteNotifier extends ChangeNotifier {
  final IClienteRepository repository;

  List<ClienteModel> _clientes = [];
  List<ClienteModel> get clientes => _clientes;

  ClienteNotifier(this.repository);

  Future<void> cargarClientes() async {
    _clientes = await repository.obtenerTodosLosClientes();
    notifyListeners();
  }

  Future<void> guardarNuevoCliente({
    required String nombre,
    required String identificacion,
    required String telefono,
    required String direccion,
  }) async {
    final nuevoCliente = ClienteModel()
      ..nombre = nombre
      ..identificacion = identificacion
      ..telefono = telefono
      ..direccion = direccion;

    await repository.registrarCliente(nuevoCliente);
    await cargarClientes(); // Recarga la lista para que la UI se actualice
  }

}