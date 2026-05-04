// lib/domain/use_cases/registrar_pago_usecase.dart
import '../entities/prestamo.dart';
import '../../data/repositories/prestamo_repository.dart';
import '../../data/models/pago_model.dart';

class RegistrarPagoUseCase {
  final IPrestamoRepository repository;

  RegistrarPagoUseCase(this.repository);

  Future<void> ejecutar(Prestamo prestamo, double montoPago) async {
    // Regla de Negocio RN-04: El pago no puede ser mayor al saldo
    if (montoPago > prestamo.saldoPendiente) {
      throw Exception("El pago ingresado es mayor al saldo pendiente.");
    }

    // Actualizamos el saldo
    prestamo.saldoPendiente -= montoPago;

    // Regla de Negocio RN-03: Solo se finaliza si el saldo es cero
    if (prestamo.saldoPendiente <= 0) {
      prestamo.estado = 'FINALIZADO';
    }

    // Crear el registro del pago
    final nuevoPago = PagoModel()
      ..idPrestamo = prestamo.id // Asumiendo que tu entidad Prestamo tiene un int id
      ..fechaPago = DateTime.now()
      ..montoPagado = montoPago
      ..diasRetraso = _calcularDiasRetraso(prestamo);

    // Guardamos la actualización del préstamo y el registro del pago
    await repository.actualizarPrestamoYRegistrarPago(prestamo, nuevoPago);
  }

  int _calcularDiasRetraso(Prestamo prestamo) {
    // Aquí iría tu lógica para verificar si la fecha actual superó la fecha de pago esperada
    // Retorna 0 si está al día.
    return 0;
  }
}