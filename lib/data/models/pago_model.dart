// lib/data/models/pago_model.dart
import 'package:isar/isar.dart';

part 'pago_model.g.dart';

@collection
class PagoModel {
  Id id = Isar.autoIncrement;

  late int idPrestamo; // Relación con el préstamo
  late DateTime fechaPago;
  late double montoPagado;
  late int diasRetraso;
}