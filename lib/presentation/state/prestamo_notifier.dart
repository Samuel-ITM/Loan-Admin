// lib/presentation/state/prestamo_notifier.dart
import 'package:flutter/material.dart';
import 'package:loan_admin/data/models/prestamo_model.dart';
import '../../data/models/cliente_model.dart';
import '../../data/models/pago_model.dart';
import '../../domain/entities/prestamo.dart';
import '../../data/repositories/prestamo_repository.dart';

class PrestamoNotifier extends ChangeNotifier {
  final IPrestamoRepository repository;

  List<PrestamoModel> _prestamos = [];
  List<PrestamoModel> get prestamos => _prestamos;

  List<PagoModel> _todosLosPagos = [];
  List<PagoModel> pagos = [];

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  double get totalPrestado => _prestamos.fold(0, (sum, p) => sum + p.montoOriginal);

  double get totalPendiente => _prestamos.where((p) => p.estado != 'FINALIZADO')
      .fold(0, (sum, p) => sum + p.saldoPendiente);

  double get totalRecuperado => _todosLosPagos.fold(0, (sum, p) => sum + p.montoPagado);

  int get cantidadEnMora => _prestamos.where((p) => p.estado == 'MORA').length;

// Porcentaje de recuperación para el gráfico
  double get porcentajeRecuperacion => totalPrestado > 0 ? (totalRecuperado / totalPrestado) : 0;

  PrestamoNotifier(this.repository);

  // Los widgets que "escuchen" a este Notifier se actualizarán cuando llamemos a notifyListeners()
  Future<void> cargarPrestamos() async {
    _isLoading = true;
    notifyListeners(); // Notifica a la UI que muestre un círculo de carga

    // Verificar y actualizar préstamos en mora antes de cargar
    await repository.verificarYActualizarPrestamosEnMora();

    _prestamos = await repository.obtenerTodosLosPrestamos();
    _todosLosPagos = await repository.obtenerTodosLosPagos();

    _isLoading = false;
    notifyListeners(); // Notifica a la UI que quite la carga y muestre la lista
  }

  Future<void> registrarNuevoPrestamo(Prestamo prestamo) async {
    await repository.guardarPrestamo(prestamo);
    await cargarPrestamos(); // Recarga la lista y notifica a la UI
  }

  // lib/presentation/state/prestamo_notifier.dart (Añadir método)
  Future<void> abonarAPrestamo({
    required PagoModel pago,
    required int prestamoId,
    required double nuevoSaldo
  }) async {
    _isLoading = true;
    notifyListeners();

    await repository.registrarPago(pago, prestamoId, nuevoSaldo);
    await cargarPrestamos(); // Refresca la lista global

    _isLoading = false;
    notifyListeners();
  }
  Future<void> cargarPagos(int prestamoId) async {
    pagos = await repository.obtenerPagosPorPrestamo(prestamoId);
    notifyListeners();
  }

  Future<ClienteModel?> obtenerCliente(int idCliente) {
    return repository.obtenerClientePorId(idCliente);
  }
}