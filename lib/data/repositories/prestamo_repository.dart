// lib/data/repositories/prestamo_repository.dart
import 'package:isar/isar.dart';
import 'package:loan_admin/data/models/pago_model.dart';

import '../../domain/entities/prestamo.dart';
import '../../core/database/isar_service.dart';
import '../models/cliente_model.dart';
import '../models/prestamo_model.dart';

abstract class IPrestamoRepository {
  Future<void> guardarPrestamo(Prestamo prestamo);
  Future<List<PrestamoModel>> obtenerPrestamosActivos();
  Future<List<PrestamoModel>> obtenerTodosLosPrestamos();
  Future<List<PagoModel>> obtenerTodosLosPagos();

  Future<void> actualizarPrestamoYRegistrarPago(Prestamo prestamo, PagoModel nuevoPago);

  Future<void> registrarPago(PagoModel pago, int prestamoId, double nuevoSaldo);
  Future<List<PagoModel>> obtenerPagosPorPrestamo(int prestamoId);
  Future<ClienteModel?> obtenerClientePorId(int IdCliente);
  Future<void> verificarYActualizarPrestamosEnMora();
}

class PrestamoRepositoryImpl implements IPrestamoRepository {
  @override
  Future<void> guardarPrestamo(Prestamo prestamo) async {
    final db = await IsarService.getInstance();

    final modelo = PrestamoModel()
      ..idCliente = prestamo.idCliente
      ..montoOriginal = prestamo.montoOriginal
      ..tasaInteres = prestamo.tasaInteres
      ..saldoPendiente = prestamo.saldoPendiente
      ..frecuenciaPago = prestamo.frecuenciaPago
      ..fechaInicio = DateTime.now()
      ..estado = prestamo.estado;

    await db.writeTxn(() async {
      await db.prestamoModels.put(modelo);
    });
  }

  @override
  Future<List<PrestamoModel>> obtenerPrestamosActivos() async {
    // Aquí iría la consulta a la base de datos local
    final db = await IsarService.getInstance();
    return db.prestamoModels.filter().estadoEqualTo('ACTIVO').findAll();
    //return [];
  }

  @override
  Future<List<PrestamoModel>> obtenerTodosLosPrestamos() async {
    final db = await IsarService.getInstance();
    return db.prestamoModels.where().findAll();
  }

  @override
  Future<List<PagoModel>> obtenerTodosLosPagos() async {
    final db = await IsarService.getInstance();
    return db.pagoModels.where().findAll();
  }

  @override
  Future<void> actualizarPrestamoYRegistrarPago(Prestamo prestamo, PagoModel nuevoPago) async {
    final db = await IsarService.getInstance();

    await db.writeTxn(() async {
      // Guardar el pago
      await db.pagoModels.put(nuevoPago);

      // Actualizar el préstamo
      final prestamoModel = await db.prestamoModels.get(prestamo.id);
      if (prestamoModel != null) {
        prestamoModel.saldoPendiente = prestamo.saldoPendiente;
        prestamoModel.estado = prestamo.estado;
        await db.prestamoModels.put(prestamoModel);
      }
    });
  }

  // lib/data/repositories/prestamo_repository.dart (Actualización)
  @override
  Future<void> registrarPago(PagoModel pago, int prestamoId, double nuevoSaldo) async {
    final db = await IsarService.getInstance();

    await db.writeTxn(() async {
      // 1. Guardamos el registro del pago
      await db.pagoModels.put(pago);

      // 2. Buscamos y actualizamos el préstamo
      final prestamo = await db.prestamoModels.get(prestamoId);
      if (prestamo != null) {
        prestamo.saldoPendiente = nuevoSaldo;
        // RN-03: Si el saldo llega a 0, se marca como FINALIZADO
        if (nuevoSaldo <= 0) {
          prestamo.estado = 'FINALIZADO';
        }
        await db.prestamoModels.put(prestamo);
      }
    });
  }

// También añade este método para traer los pagos de un préstamo
  @override
  Future<List<PagoModel>> obtenerPagosPorPrestamo(int prestamoId) async {
    final db = await IsarService.getInstance();
    return await db.pagoModels.filter().idPrestamoEqualTo(prestamoId).findAll();
  }
  @override
  Future<ClienteModel?> obtenerClientePorId(int idCliente) async {
    final db = await IsarService.getInstance();
    return await db.clienteModels.get(idCliente);
  }

  // Método para verificar y actualizar préstamos en mora
  @override
  Future<void> verificarYActualizarPrestamosEnMora() async {
    final db = await IsarService.getInstance();
    final prestamos = await db.prestamoModels.where().findAll();
    final ahora = DateTime.now();

    for (final prestamo in prestamos) {
      // Solo verificar préstamos activos
      if (prestamo.estado == 'ACTIVO' && prestamo.saldoPendiente > 0) {
        // Obtener el último pago de este préstamo
        final pagos = await db.pagoModels
            .filter()
            .idPrestamoEqualTo(prestamo.id)
            .sortByFechaPagoDesc()
            .findAll();

        if (pagos.isNotEmpty) {
          final ultimoPago = pagos.first;
          final diasDesdePago =
              ahora.difference(ultimoPago.fechaPago).inDays;
          final diasFrecuencia = _parsearFrecuenciaADias(prestamo.frecuenciaPago);

          // Si los días desde el último pago superan la frecuencia, marcar como MORA
          if (diasDesdePago > diasFrecuencia) {
            prestamo.estado = 'MORA';
            await db.writeTxn(() async {
              await db.prestamoModels.put(prestamo);
            });
          }
        } else {
          // Si no hay pagos registrados, verificar desde la fecha de inicio
          final diasDesdeFecha =
              ahora.difference(prestamo.fechaInicio).inDays;
          final diasFrecuencia = _parsearFrecuenciaADias(prestamo.frecuenciaPago);

          if (diasDesdeFecha > diasFrecuencia) {
            prestamo.estado = 'MORA';
            await db.writeTxn(() async {
              await db.prestamoModels.put(prestamo);
            });
          }
        }
      }
    }
  }

  // Función helper para parsear la frecuencia a días
  int _parsearFrecuenciaADias(String frecuencia) {
    switch (frecuencia.toUpperCase()) {
      case 'SEMANAL':
        return 7;
      case 'QUINCENAL':
        return 15;
      case 'MENSUAL':
        return 30;
      default:
        return 30; // Valor por defecto
    }
  }
}