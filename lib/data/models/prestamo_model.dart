// lib/data/models/prestamo_model.dart
import 'package:isar/isar.dart';

part 'prestamo_model.g.dart';

@collection
class PrestamoModel {
  Id id = Isar.autoIncrement;

  late int idCliente; // Relación con el cliente
  late double montoOriginal;
  late double tasaInteres;
  //late String tipoInteres;
  late DateTime fechaInicio;
  //late DateTime fechaFin = null;
  late String frecuenciaPago;
  late double saldoPendiente;
  late String estado; // ACTIVO, FINALIZADO, MORA
}