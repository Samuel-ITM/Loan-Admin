// PATRÓN FACTORY METHOD: Encapsula la lógica de creación de objetos complejos
import '../entities/prestamo.dart';
import 'calculadora_interes.dart';

class PrestamoFactory {
  static Prestamo crearPrestamo({
    required int id,
    required int idCliente, //Todo préstamo debe estar asociado a un cliente (RN-01)
    required double monto,
    required double tasaInteres,
    //required String tipoInteres,
    required String frecuenciaPago, // Semanal, quincenal, mensual (RN-05)
  }) {
    if (tasaInteres < 0) {
      throw Exception("La tasa de interés no puede ser negativa"); // RN-02
    }


    EstrategiaInteres estrategia;
    // if (tipoInteres == 'SIMPLE') {
    //   estrategia = InteresSimple();
    // } else {
    //   // Por defecto
    //   estrategia = InteresSimple();
    // }
    estrategia = InteresSimple();
    double totalAPagar = estrategia.calcularValorTotal(monto, tasaInteres);

    return Prestamo(
      id: id,
      idCliente: idCliente,
      montoOriginal: monto,
      tasaInteres: tasaInteres,
      saldoPendiente: totalAPagar,
      frecuenciaPago: frecuenciaPago,
      estado: 'ACTIVO',
    );
  }
}