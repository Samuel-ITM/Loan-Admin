// lib/data/repositories/cliente_repository.dart
import '../../core/database/isar_service.dart';
import '../models/cliente_model.dart';
import 'package:isar/isar.dart';

abstract class IClienteRepository {
  Future<void> registrarCliente(ClienteModel cliente);
  Future<List<ClienteModel>> obtenerTodosLosClientes();

}

class ClienteRepositoryImpl implements IClienteRepository {
  @override
  Future<void> registrarCliente(ClienteModel cliente) async {
    final db = await IsarService.getInstance();
    await db.writeTxn(() async {
      await db.clienteModels.put(cliente);
    });
  }

  @override
  Future<List<ClienteModel>> obtenerTodosLosClientes() async {
    final db = await IsarService.getInstance();
    return await db.clienteModels.where().findAll();
  }


}